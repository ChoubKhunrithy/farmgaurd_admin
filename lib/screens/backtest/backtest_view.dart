import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/admin_colors.dart';
import '../../constants/provinces.dart';
import '../../routes/app_routes.dart';
import '../../widgets/admin_shell.dart';
import '../../widgets/card_box.dart';
import 'backtest_controller.dart';

class BacktestView extends GetView<BacktestController> {
  const BacktestView({super.key});

  @override
  Widget build(BuildContext context) {
    return AdminShell(
      route: AppRoutes.backtest,
      titleKey: 'nav_backtest',
      child: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: CardBox(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text('backtest_hint'.tr, style: const TextStyle(color: AdminColors.mute)),
              const SizedBox(height: 16),
              Obx(() => DropdownButtonFormField<String>(
                    value: controller.provinceId.value,
                    decoration: InputDecoration(labelText: 'province'.tr, border: const OutlineInputBorder()),
                    items: [
                      for (final e in provinceNamesKm.entries) DropdownMenuItem(value: e.key, child: Text(e.value)),
                    ],
                    onChanged: (v) => controller.provinceId.value = v ?? controller.provinceId.value,
                  )),
              const SizedBox(height: 12),
              TextField(controller: controller.start, decoration: InputDecoration(labelText: 'start_date'.tr, border: const OutlineInputBorder())),
              const SizedBox(height: 12),
              TextField(controller: controller.end, decoration: InputDecoration(labelText: 'end_date'.tr, border: const OutlineInputBorder())),
              const SizedBox(height: 12),
              TextField(controller: controller.event, decoration: InputDecoration(labelText: 'event_date'.tr, border: const OutlineInputBorder())),
              const SizedBox(height: 16),
              Obx(() => FilledButton(
                    onPressed: controller.loading.value ? null : controller.run,
                    child: controller.loading.value
                        ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                        : Text('run'.tr),
                  )),
              Obx(() => controller.error.value.isEmpty
                  ? const SizedBox.shrink()
                  : Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Text(controller.error.value, style: const TextStyle(color: AdminColors.red)),
                    )),
              Obx(() => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [for (final l in controller.lines) Padding(padding: const EdgeInsets.only(top: 8), child: Text(l))],
                  )),
            ]),
          ),
        ),
      ),
    );
  }
}
