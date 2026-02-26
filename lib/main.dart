import 'package:daily_health_tracker/controllers/auth_controller.dart';
import 'package:daily_health_tracker/controllers/theme_controller.dart';
import 'package:daily_health_tracker/controllers/timer_controller.dart';
import 'package:daily_health_tracker/routes/app_routes.dart';
import 'package:daily_health_tracker/services/api_service.dart';
import 'package:daily_health_tracker/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:google_sign_in/google_sign_in.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await GoogleSignIn.instance.initialize(
      serverClientId:
          '688591665935-lajr9rar6os3dffqd44543f71pi2t9cb.apps.googleusercontent.com',
    );
  } catch (e) {
    debugPrint('Google init failed: $e');
  }

  Get.put(AuthService(), permanent: true);
  Get.put(ApiService(), permanent: true);
  Get.put(AuthController(), permanent: true);
  Get.put(ThemeController(), permanent: true);
  Get.put(TimerController(), permanent: true);

  runApp(const DailyHealthTracker());
}

class DailyHealthTracker extends StatelessWidget {
  const DailyHealthTracker({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Daily Health Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.light,
        ),
        cardTheme: CardThemeData(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          color: Colors.white, 
        ),
        scaffoldBackgroundColor: Colors.grey[50],
        textTheme: GoogleFonts.poppinsTextTheme().apply(
          bodyColor: Colors.black87,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
        cardTheme: CardThemeData(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          color: Colors.grey[850], 
        ),
        scaffoldBackgroundColor: Colors.grey[900],
        textTheme: GoogleFonts.poppinsTextTheme().apply(
          bodyColor: Colors.white70,
        ),
      ),
      themeMode: ThemeMode.system,
      initialRoute: '/login',
      getPages: AppRoutes.pages,
    );
  }
}
