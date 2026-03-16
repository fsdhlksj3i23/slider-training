import 'package:get/get.dart';
import 'package:confetti/confetti.dart';
import 'package:sliders_new/services/game_service.dart';

class GameController extends GetxController {
  final gameService = Get.put(GameService());

  ConfettiController getConfettiController(){
    return gameService.confettiController;
  }

}