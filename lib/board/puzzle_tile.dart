import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sliders_new/board/puzzle_board_controller.dart';
import '../constants.dart';

class PuzzleTile extends GetView<PuzzleBoardController> {
  final int value;
  final int index;
  final bool isLocked;

  const PuzzleTile({super.key, required this.value, required this.index, required this.isLocked});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final bool movable = controller.isMovable(index) && !isLocked;

      return GestureDetector(
        onTap: isLocked ? null : () => controller.moveTile(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: isLocked
                ? Colors.orange
                : (movable ? Colors.teal : Color(0x80009688)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              '$value',
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold
              ),
            ),
          ),
        ),
      );
    });
  }
}