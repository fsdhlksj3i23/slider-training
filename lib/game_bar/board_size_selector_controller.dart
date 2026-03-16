import 'package:get/get.dart';

import '../constants.dart';
import '../services/game_service.dart';

class BoardSizeSelectorController extends GetxController {
  final gameService = Get.find<GameService>();

  int get currentSize => gameService.gridSize.value;

  bool get canDecrement => currentSize > 2;
  bool get canIncrement => currentSize < 8;

  void increment() {
    if (canIncrement) {
      gameService.resizeGrid(currentSize + 1);
    }
  }

  void decrement() {
    if (canDecrement) {
      gameService.resizeGrid(currentSize - 1);
    }
  }
}