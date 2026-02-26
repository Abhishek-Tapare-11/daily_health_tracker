import 'package:daily_health_tracker/controllers/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../routes/app_routes.dart';
import '../widgets/stat_card.dart'; 
import '../widgets/nav_tile.dart'; 
class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final authCtrl = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Health Tracker'),
        actions: [
          Obx(() {
            final themeCtrl = Get.find<ThemeController>();
            return IconButton(
              icon: Icon(
                themeCtrl.isDarkMode.value ? Icons.light_mode : Icons.dark_mode,
                color: Theme.of(context).iconTheme.color,
              ),
              onPressed: themeCtrl.toggleTheme,
              tooltip: 'Toggle Dark/Light Mode',
            );
          }),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: authCtrl.logout,
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Obx(() {
        final user = authCtrl.user.value;
        if (user == null || user.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Header
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: NetworkImage(user['photo'] ?? ''),
                        onBackgroundImageError: (_, __) =>
                            const Icon(Icons.person, size: 40),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user['name'] ?? 'User',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              user['email'] ?? '',
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Today's Stats
              const Text(
                "Today's Overview",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 1,
                mainAxisSpacing: 1,
                childAspectRatio: 1,
                children: const [
                  StatCard(
                    icon: Icons.directions_run,
                    title: "Steps",
                    value: "8,421",
                    color: Colors.orange,
                  ),
                  StatCard(
                    icon: Icons.local_drink,
                    title: "Water",
                    value: "2.1 L",
                    color: Colors.blue,
                  ),
                  StatCard(
                    icon: Icons.local_fire_department,
                    title: "Calories",
                    value: "2,150",
                    color: Colors.red,
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Quick Access
              const Text(
                "Explore More",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.5,
                children: [
                  NavTile(
                    icon: Icons.show_chart,
                    label: "Progress Graph",
                    onTap: () => Get.toNamed(AppRoutes.graph),
                  ),
                  NavTile(
                    icon: Icons.history,
                    label: "Activity Logs",
                    onTap: () => Get.toNamed(AppRoutes.logs),
                  ),
                  NavTile(
                    icon: Icons.timer_outlined,
                    label: "Walk Reminder",
                    onTap: () => Get.toNamed(AppRoutes.timer),
                  ),
                  NavTile(
                    icon: Icons.settings,
                    label: "Settings",
                    onTap: () {},
                  ),
                ],
              ),
            ],
          ),
        );
      }),
    );
  }
}
