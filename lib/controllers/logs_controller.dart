import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/api_service.dart';

class LogsController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>(); 

  final RxList<dynamic> logs = <dynamic>[].obs;
  final RxBool isLoading = false.obs;       
  final RxBool isLoadingMore = false.obs;   
  final RxBool hasMore = true.obs;         

  int _currentPage = 1;
  final int _limit = 10;

  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    fetchInitialLogs();

    scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent - 200 && 
        !isLoadingMore.value &&
        hasMore.value) {
      loadMoreLogs();
    }
  }

  Future<void> fetchInitialLogs() async {
    isLoading.value = true;
    final newLogs = await _apiService.fetchActivityLogs(_currentPage, limit: _limit);

    logs.addAll(newLogs);
    hasMore.value = newLogs.length == _limit;
    isLoading.value = false;
  }

  Future<void> loadMoreLogs() async {
    isLoadingMore.value = true;
    _currentPage++;

    final newLogs = await _apiService.fetchActivityLogs(_currentPage, limit: _limit);

    if (newLogs.isNotEmpty) {
      logs.addAll(newLogs);
    }

    hasMore.value = newLogs.length == _limit;
    isLoadingMore.value = false;
  }

  Future<void> refreshLogs() async {
    _currentPage = 1;
    logs.clear();
    hasMore.value = true;
    await fetchInitialLogs();
  }

  @override
  void onClose() {
    scrollController.removeListener(_scrollListener);
    scrollController.dispose();
    super.onClose();
  }
}