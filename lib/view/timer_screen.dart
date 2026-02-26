import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/timer_controller.dart';

class TimerView extends StatelessWidget {
  const TimerView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TimerController>(); 

    return Scaffold(
      appBar: AppBar(
        title: const Text('Next Activity Reminder'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(
              () => Text(
                _formatTime(controller.remainingSeconds.value),
                style: TextStyle(
                  fontSize: 88,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 6,
                  color: controller.remainingSeconds.value < 60
                      ? Colors.redAccent
                      : Theme.of(context).colorScheme.primary,
                ),
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              'Time until next walk / stretch reminder',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 40),

            // Progress indicator
            Obx(
              () => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 48.0),
                child: LinearProgressIndicator(
                  value: controller.remainingSeconds.value / 600,
                  minHeight: 12,
                  backgroundColor: Colors.grey[300],
                  valueColor: AlwaysStoppedAnimation<Color>(
                    controller.remainingSeconds.value < 60
                        ? Colors.redAccent
                        : Theme.of(context).colorScheme.primary,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),

            const SizedBox(height: 8),

            Obx(
              () => Text(
                '${(controller.remainingSeconds.value / 60).floor()} min remaining',
                style: TextStyle(
                  fontSize: 14,
                  color: controller.remainingSeconds.value < 60
                      ? Colors.redAccent
                      : Colors.grey[700],
                ),
              ),
            ),

            const SizedBox(height: 60),

            // Control buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Pause / Resume Button
                Obx(
                  () => ElevatedButton.icon(
                    onPressed: controller.pauseOrResumeTimer,
                    icon: Icon(
                      controller.isRunning.value ? Icons.pause : Icons.play_arrow,
                      size: 28,
                    ),
                    label: Text(
                      controller.isRunning.value ? 'Pause' : 'Resume',
                      style: const TextStyle(fontSize: 18),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: controller.isRunning.value
                          ? Colors.orange.shade700
                          : Colors.green.shade700,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                    ),
                  ),
                ),

                const SizedBox(width: 32),

                // Reset Button
                ElevatedButton.icon(
                  onPressed: controller.resetTimer,
                  icon: const Icon(Icons.refresh, size: 28),
                  label: const Text('Reset', style: TextStyle(fontSize: 18)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey.shade700,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),

            const Text(
              'Timer auto-starts on screen load',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(int seconds) {
    final min = (seconds ~/ 60).toString().padLeft(2, '0');
    final sec = (seconds % 60).toString().padLeft(2, '0');
    return '$min:$sec';
  }
}