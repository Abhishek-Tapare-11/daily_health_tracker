import 'package:get/get.dart';
import 'package:intl/intl.dart';

class GraphController extends GetxController {
  final RxList<Map<String, dynamic>> weeklySteps = <Map<String, dynamic>>[].obs;

  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchWeeklyData();
  }

  Future<void> fetchWeeklyData() async {
    isLoading.value = true;

    await Future.delayed(const Duration(milliseconds: 800));

    final now = DateTime.now();
    final List<Map<String, dynamic>> mockData = [];

    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      mockData.add({
        'date': date,
        'steps': 4000 + (i * 1500) + (DateTime.now().millisecond % 2000),
        'formattedDate': DateFormat('E').format(date),
      });
    }

    weeklySteps.value = mockData;
    isLoading.value = false;
  }
}