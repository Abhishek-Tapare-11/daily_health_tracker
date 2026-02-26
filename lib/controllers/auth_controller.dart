import 'package:get/get.dart';
import '../routes/app_routes.dart';
import '../services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService _authService = Get.put<AuthService>(AuthService(), permanent: true);

  final Rxn<Map<String, String>> user = Rxn<Map<String, String>>();

  Future<void> login() async {
    final data = await _authService.signIn();
    if (data != null) {
      user.value = data;
      Get.offNamed(AppRoutes.dashboard);
    }
  }

  Future<void> logout() async {
    await _authService.signOut();
    user.value = null;
    Get.offAllNamed(AppRoutes.login);
  }
}