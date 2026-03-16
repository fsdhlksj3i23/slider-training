import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sliders_new/game_bar/game_bar_controller.dart';
import 'info_box.dart';
import 'board_size_selector.dart';

class GameBar extends StatelessWidget {
  const GameBar({super.key});

  @override
  Widget build(BuildContext context) {
    final GameBarController gameBarController = Get.put(GameBarController());

    return
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() => InfoBox(
              label: "זמן",
              value: gameBarController.getPlayTime(),
            )),

          Obx(() => InfoBox(
            label: "מהלכים",
            value: "${gameBarController.getMoveCount()}",
          )),

          BoardSizeSelector(),
        ],
      );
  }
}