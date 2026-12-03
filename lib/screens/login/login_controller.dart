import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/api/services/base_api_service.dart';
import '../../core/controllers/auth_controller.dart';
import '../../routes/app_routes.dart';

class LoginController extends GetxController {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final RxBool loading = false.obs;
  final RxString error = ''.obs;

  Future<void> submit() async {
    if (email.text.trim().isEmpty || password.text.isEmpty) return;
    loading.value = true;
    error.value = '';
    try {
      await Get.find<AuthController>().login(email.text, password.text);
      Get.offAllNamed(AppRoutes.dashboard);
    } on ApiException catch (e) {
      error.value = e.message;
    } finally {
      loading.value = false;
    }
  }

  @override
  void onClose() {
    email.dispose();
    password.dispose();
    super.onClose();
  }
}
