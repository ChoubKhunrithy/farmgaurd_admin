import 'package:get/get.dart';

import '../../routes/app_routes.dart';
import '../api/services/auth_api_service.dart';
import '../api/token_store.dart';

class AuthController extends GetxController {
  final AuthApiService _api = AuthApiService();
  final RxBool isLoggedIn = false.obs;
  final RxString email = ''.obs;

  /// Called from the splash screen: re-validates a stored token.
  Future<bool> restore() async {
    await TokenStore.load();
    if (TokenStore.token == null) return false;
    try {
      email.value = await _api.me();
      isLoggedIn.value = true;
      return true;
    } catch (_) {
      await TokenStore.clear();
      return false;
    }
  }

  /// Throws ApiException on failure.
  Future<void> login(String emailInput, String password) async {
    final token = await _api.login(emailInput.trim(), password);
    await TokenStore.save(token);
    email.value = emailInput.trim();
    isLoggedIn.value = true;
  }

  Future<void> logout() async {
    await TokenStore.clear();
    isLoggedIn.value = false;
    email.value = '';
    Get.offAllNamed(AppRoutes.login);
  }
}
