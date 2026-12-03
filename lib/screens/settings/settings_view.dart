import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/admin_colors.dart';
import '../../core/api/api_config.dart';
import '../../core/controllers/auth_controller.dart';
import '../../routes/app_routes.dart';
import '../../widgets/admin_shell.dart';
import '../../widgets/card_box.dart';
import 'settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    return AdminShell(
      route: AppRoutes.settings,
      titleKey: 'nav_settings',
      child: ListView(children: [
        CardBox(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Obx(() => SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('language'.tr),
                  subtitle: Text(controller.khmer.value ? 'ខ្មែរ' : 'English'),
                  value: controller.khmer.value,
                  onChanged: (_) => controller.toggleLanguage(),
                )),
            const Divider(),
            Text('api_url'.tr, style: const TextStyle(color: AdminColors.mute, fontSize: 12)),
            Text(ApiConfig.v1),
            const Divider(),
            Obx(() => Text(auth.email.value)),
          ]),
        ),
      ]),
    );
  }
}
