import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/admin_colors.dart';
import '../../routes/app_routes.dart';
import '../../widgets/admin_shell.dart';
import '../../widgets/card_box.dart';
import '../../widgets/level_chip.dart';
import 'alerts_controller.dart';

class AlertsView extends GetView<AlertsController> {
  const AlertsView({super.key});

  @override
  Widget build(BuildContext context) {
    return AdminShell(
      route: AppRoutes.alerts,
      titleKey: 'nav_alerts',
      actions: [IconButton(onPressed: controller.load, icon: const Icon(Icons.refresh), tooltip: 'refresh'.tr)],
      child: Obx(() {
        if (controller.loading.value && controller.suggestions.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.error.value.isNotEmpty) {
          return Center(child: Text(controller.error.value, style: const TextStyle(color: AdminColors.red)));
        }
        return ListView(children: [
          Text('alerts_hint'.tr, style: const TextStyle(color: AdminColors.mute)),
          const SizedBox(height: 16),
          if (controller.suggestions.isEmpty) Text('no_data'.tr),
          for (final r in controller.suggestions)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: CardBox(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(child: Text(r.provinceKm, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
                    LevelChip(level: r.level),
                  ]),
                  const SizedBox(height: 8),
                  Text(r.adviceKm),
                  const SizedBox(height: 4),
                  Text(r.adviceEn, style: const TextStyle(color: AdminColors.mute, fontSize: 13)),
                ]),
              ),
            ),
        ]);
      }),
    );
  }
}
