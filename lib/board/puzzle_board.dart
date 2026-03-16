import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sliders_new/board/puzzle_board_controller.dart';
import 'package:sliders_new/board/win_animation.dart';
import 'puzzle_tile.dart';
import '../constants.dart';

class PuzzleBoard extends StatelessWidget {
  final controller = Get.put(PuzzleBoardController());

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Obx(() {
            final isWon = controller.isGameWon();
            final tileSize = (500 - 16) / controller.getBoardSize();

            return WinAnimationWrapper(
              isWon: isWon,
              child: SizedBox(
                width: 500,
                height: 500,
                child: Stack(
                  children: controller.board.asMap().entries.map((entry) {
                    final value = entry.value;
                    if (value == PuzzleBoardController.emptyTileValue) return const SizedBox.shrink();

                    final currentIndex = controller.board.indexOf(value);

                    return AnimatedPositioned(
                      key: ValueKey(value),
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeOut,
                      left: controller.getCol(currentIndex) * tileSize,
                      top: controller.getRow(currentIndex) * tileSize,
                      width: tileSize,
                      height: tileSize,
                      child: PuzzleTile(value: value, index: currentIndex, isLocked: isWon),
                    );
                  }).toList(),
                ),
              ),
            );
          }),
          ElevatedButton.icon(
            onPressed: controller.newGame,
            icon: const Icon(Icons.refresh),
            label: const Text('משחק חדש'),
          ),
        ],
      ),
    );
  }
}