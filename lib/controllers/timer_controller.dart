import 'dart:async';

import 'package:get/get.dart';

class TimerController extends GetxController {
  final RxInt remainingSeconds = 600.obs;
  final RxBool isRunning = true.obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  void startTimer() {
    _timer?.cancel();
    isRunning.value = true;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds.value > 0) {
        remainingSeconds.value--;
      } else {
        timer.cancel();
        isRunning.value = false;
        Get.snackbar(
          'Time\'s Up!',
          'Time for your next activity / walk reminder!',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 4),
        );
      }
    });
  }

  void pauseOrResumeTimer() {
    if (isRunning.value) {
      _timer?.cancel();
      isRunning.value = false;
    } else {
      startTimer(); // resume from current remaining time
    }
  }

  void resetTimer() {
    _timer?.cancel();
    remainingSeconds.value = 600;
    isRunning.value = true;
    startTimer();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}