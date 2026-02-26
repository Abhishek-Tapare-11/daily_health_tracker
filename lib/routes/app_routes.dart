import 'package:daily_health_tracker/view/dashboard_screen.dart';
import 'package:daily_health_tracker/view/graph_screen.dart';
import 'package:daily_health_tracker/view/login_screen.dart';
import 'package:daily_health_tracker/view/logs_screen.dart';
import 'package:daily_health_tracker/view/timer_screen.dart';
import 'package:get/get.dart';

class AppRoutes {
  static const login     = '/login';
  static const dashboard = '/dashboard';
  static const graph     = '/graph';
  static const logs      = '/logs';
  static const timer     = '/timer';

  static final pages = [
        GetPage(name: '/login', page: () => const LoginScreen()),
        GetPage(name: '/dashboard', page: () => const DashboardView()),
        GetPage(name: '/graph', page: () => const GraphView()),
        GetPage(name: '/logs', page: () => const LogsView()),
        GetPage(name: '/timer', page: () => const TimerView()),
  ];
}