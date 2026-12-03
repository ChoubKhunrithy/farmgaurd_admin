import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/admin_colors.dart';
import '../../constants/provinces.dart';
import '../../routes/app_routes.dart';
import '../../widgets/admin_shell.dart';
import '../../widgets/card_box.dart';
import 'farmer_reports_controller.dart';

class FarmerReportsView extends GetView<FarmerReportsController> {
  const FarmerReportsView({super.key});

  @override
  Widget build(BuildContext context) {
    return AdminShell(
      route: AppRoutes.farmerReports,
      titleKey: 'nav_farmer_reports',
      actions: [IconButton(onPressed: controller.load, icon: const Icon(Icons.refresh), tooltip: 'refresh'.tr)],
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Obx(() => Wrap(spacing: 8, children: [
              for (final s in const ['pending', 'verified', 'rejected'])
                ChoiceChip(
                  label: Text(s.tr),
                  selected: controller.status.value == s,
                  onSelected: (_) => controller.select(s),
                ),
            ])),
        const SizedBox(height: 16),
        Expanded(
          child: Obx(() {
            if (controller.loading.value && controller.items.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            if (controller.error.value.isNotEmpty) {
              return Text(controller.error.value, style: const TextStyle(color: AdminColors.red));
            }
            if (controller.items.isEmpty) return Text('no_data'.tr);
            return ListView(children: [
              for (final r in controller.items)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: CardBox(
                    child: Row(children: [
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('${provinceNamesKm[r.provinceId] ?? r.provinceId} · ${r.kind} · ${r.severity}/3',
                              style: const TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Text(r.note),
                          const SizedBox(height: 4),
                          Text(r.createdAt, style: const TextStyle(fontSize: 12, color: AdminColors.mute)),
                        ]),
                      ),
                      if (r.status != 'verified')
                        TextButton(onPressed: () => controller.moderate(r, 'verified'), child: Text('verify'.tr)),
                      if (r.status != 'rejected')
                        TextButton(onPressed: () => controller.moderate(r, 'rejected'), child: Text('reject'.tr)),
                    ]),
                  ),
                ),
            ]);
          }),
        ),
      ]),
    );
  }
}
