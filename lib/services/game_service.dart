import 'package:get/get.dart';
import 'package:confetti/confetti.dart';
import 'package:sliders_new/services/timer_service.dart';
import '../constants.dart';

class GameService extends GetxService {
  final isGameWon = false.obs;
  final isGameStarted = false.obs;
  final moveCount = 0.obs;
  final gridSize = 3.obs;
  late ConfettiController confettiController;

  final timerService = Get.put(TimerService());

  @override
  void onInit() {
    super.onInit();
    confettiController = ConfettiController(duration: const Duration(seconds: 5));
  }

  void initializeGame() {
    isGameWon.value = false;
    isGameStarted.value = false;
    moveCount.value = 0;

    timerService.stopTimer();
    timerService.resetTimer();
    confettiController.stop();
  }

  void winGame() {
    isGameWon.value = true;
    isGameStarted.value = false;

    timerService.stopTimer();
    confettiController.play();
  }

  void handleMove() {
    _playerFirstMove();
    moveCount.value++;
  }

  void _playerFirstMove() {
    if (moveCount.value == 0) {
      isGameStarted.value = true;
      timerService.startTimer();
    }
  }

  String getPlayTime() {
    return timerService.getFormattedTime();
  }

  void resizeGrid(int value) {
    gridSize.value = value;
    initializeGame();
  }

  @override
  void onClose() {
    confettiController.dispose();
    super.onClose();
  }
}