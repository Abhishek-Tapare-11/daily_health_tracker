import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/logs_controller.dart';

class LogsView extends StatelessWidget {
  const LogsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LogsController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Activity Logs'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: controller.refreshLogs,
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.logs.isEmpty) {
          return const Center(child: Text('No activity logs found'));
        }

        return RefreshIndicator(
          onRefresh: controller.refreshLogs,
          child: ListView.builder(
            controller: controller.scrollController,
            padding: const EdgeInsets.all(8),
            itemCount: controller.logs.length + (controller.isLoadingMore.value || controller.hasMore.value ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == controller.logs.length) {
                if (controller.isLoadingMore.value) {
                  return const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: CircularProgressIndicator()),
                  );
                } else if (!controller.hasMore.value) {
                  return const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: Text('End of logs', style: TextStyle(color: Colors.grey))),
                  );
                }
                return const SizedBox.shrink();
              }

              final log = controller.logs[index];
              return AnimatedOpacity(
                opacity: 1.0,
                duration: const Duration(milliseconds: 400),
                child: Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.teal,
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(
                      log['title'] ?? 'Unknown Activity',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      log['body'] ?? '',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}