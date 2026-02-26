import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_disposable.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService extends GetxService {
  final _googleSignIn = GoogleSignIn.instance;

  Future<Map<String, String>?> signIn() async {
    try {
      final userData = await _googleSignIn.authenticate();
      if (userData == null) return null;

      return {
        'name': userData.displayName ?? 'User',
        'email': userData.email ?? '',
        'photo': userData.photoUrl ?? '',
      };
    } on Exception catch (e) {
      Get.snackbar('Sign-in error', '$e');
      return null;
    }
  }

  Future<void> signOut() => _googleSignIn.signOut();
}