import 'package:get/get.dart';

import '../services/game_service.dart';

class GameBarController extends GetxController {
  final gameService = Get.find<GameService>();


  String getPlayTime() {
    return gameService.getPlayTime();
  }

  int getMoveCount() {
    return gameService.moveCount.value;
  }
}