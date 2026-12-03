import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/admin_colors.dart';
import '../../widgets/card_box.dart';
import 'login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: CardBox(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('login_title'.tr,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AdminColors.deep)),
                const SizedBox(height: 24),
                TextField(
                  controller: controller.email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(labelText: 'email'.tr, border: const OutlineInputBorder()),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: controller.password,
                  obscureText: true,
                  onSubmitted: (_) => controller.submit(),
                  decoration: InputDecoration(labelText: 'password'.tr, border: const OutlineInputBorder()),
                ),
                Obx(() => controller.error.value.isEmpty
                    ? const SizedBox(height: 16)
                    : Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Text(controller.error.value, style: const TextStyle(color: AdminColors.red)),
                      )),
                Obx(() => FilledButton(
                      onPressed: controller.loading.value ? null : controller.submit,
                      style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
                      child: controller.loading.value
                          ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                          : Text('sign_in'.tr),
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
