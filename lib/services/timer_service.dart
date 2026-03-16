import 'dart:async';

import 'package:get/get.dart';

class TimerService extends GetxService {
  var secondsElapsed = 0.obs;
  Timer? _timer;

  void startTimer() {
    if (_timer != null) return;

    resetTimer();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      secondsElapsed.value++;
    });
  }

  void stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  String getFormattedTime() {
    int mins = secondsElapsed ~/ 60;
    num secs = secondsElapsed % 60;
    return "${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}";
  }

  void resetTimer() {
    secondsElapsed.value = 0;
  }
}