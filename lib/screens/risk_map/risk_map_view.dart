import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/admin_colors.dart';
import '../../routes/app_routes.dart';
import '../../widgets/admin_shell.dart';
import '../../widgets/card_box.dart';
import '../../widgets/level_chip.dart';
import 'risk_map_controller.dart';

/// First version: province tiles. TODO: draw the real map (flutter_map + province boundaries from ODC/HDX).
class RiskMapView extends GetView<RiskMapController> {
  const RiskMapView({super.key});

  @override
  Widget build(BuildContext context) {
    return AdminShell(
      route: AppRoutes.riskMap,
      titleKey: 'nav_risk_map',
      actions: [IconButton(onPressed: controller.load, icon: const Icon(Icons.refresh), tooltip: 'refresh'.tr)],
      child: Obx(() {
        if (controller.loading.value && controller.items.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.error.value.isNotEmpty) {
          return Center(child: Text(controller.error.value, style: const TextStyle(color: AdminColors.red)));
        }
        return SingleChildScrollView(
          child: Wrap(spacing: 16, runSpacing: 16, children: [
            for (final r in controller.items)
              SizedBox(
                width: 340,
                child: CardBox(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Expanded(child: Text(r.provinceKm, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
                      LevelChip(level: r.level),
                    ]),
                    const SizedBox(height: 8),
                    Text('${'rain_3d'.tr}: ${r.rain3dMm == null ? '-' : '${r.rain3dMm!.round()} mm'}',
                        style: const TextStyle(color: AdminColors.mute)),
                    Text('${'river'.tr}: ${r.riverTrendKm}', style: const TextStyle(color: AdminColors.mute)),
                    const SizedBox(height: 8),
                    Text(r.adviceKm),
                  ]),
                ),
              ),
          ]),
        );
      }),
    );
  }
}
