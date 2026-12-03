import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/admin_colors.dart';
import '../../routes/app_routes.dart';
import '../../widgets/admin_shell.dart';
import '../../widgets/card_box.dart';
import '../../widgets/level_chip.dart';
import 'dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return AdminShell(
      route: AppRoutes.dashboard,
      titleKey: 'nav_dashboard',
      actions: [IconButton(onPressed: controller.load, icon: const Icon(Icons.refresh), tooltip: 'refresh'.tr)],
      child: Obx(() {
        if (controller.loading.value && controller.items.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.error.value.isNotEmpty) {
          return Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text(controller.error.value, style: const TextStyle(color: AdminColors.red)),
              const SizedBox(height: 12),
              FilledButton(onPressed: controller.load, child: Text('retry'.tr)),
            ]),
          );
        }
        return ListView(children: [
          Wrap(spacing: 16, runSpacing: 16, children: [
            _Kpi(label: 'risk_high'.tr, value: '${controller.count('high')}', color: AdminColors.red),
            _Kpi(label: 'risk_medium'.tr, value: '${controller.count('medium')}', color: AdminColors.amber),
            _Kpi(label: 'risk_low'.tr, value: '${controller.count('low')}', color: AdminColors.green),
            _Kpi(
                label: 'reports_pending'.tr,
                value: controller.pendingReports.value < 0 ? '-' : '${controller.pendingReports.value}',
                color: AdminColors.aqua),
            _Kpi(
                label: 'subscribers'.tr,
                value: controller.subscribers.value < 0 ? '-' : '${controller.subscribers.value}',
                color: AdminColors.deep),
          ]),
          const SizedBox(height: 24),
          CardBox(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: [
                  DataColumn(label: Text('province'.tr)),
                  DataColumn(label: Text('risk'.tr)),
                  DataColumn(label: Text('rain_3d'.tr)),
                  DataColumn(label: Text('river'.tr)),
                  DataColumn(label: Text('confidence'.tr)),
                ],
                rows: [
                  for (final r in controller.items)
                    DataRow(cells: [
                      DataCell(Text(r.provinceKm)),
                      DataCell(LevelChip(level: r.level)),
                      DataCell(Text(r.rain3dMm == null ? '-' : '${r.rain3dMm!.round()} mm')),
                      DataCell(Text(r.riverTrendKm)),
                      DataCell(Text(r.confidenceKm)),
                    ]),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text('demo_note'.tr, style: const TextStyle(fontSize: 12, color: AdminColors.mute)),
        ]);
      }),
    );
  }
}

class _Kpi extends StatelessWidget {
  const _Kpi({required this.label, required this.value, required this.color});
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      child: CardBox(
        child: Row(children: [
          CircleAvatar(backgroundColor: color, radius: 22, child: const Icon(Icons.water_drop, color: Colors.white, size: 20)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(label, style: const TextStyle(fontSize: 12, color: AdminColors.mute)),
              Text(value, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AdminColors.deep)),
            ]),
          ),
        ]),
      ),
    );
  }
}
