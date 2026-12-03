import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/admin_colors.dart';
import '../../routes/app_routes.dart';
import '../../widgets/admin_shell.dart';
import '../../widgets/card_box.dart';
import 'data_sources_controller.dart';

class DataSourcesView extends GetView<DataSourcesController> {
  const DataSourcesView({super.key});

  @override
  Widget build(BuildContext context) {
    return AdminShell(
      route: AppRoutes.dataSources,
      titleKey: 'nav_data_sources',
      child: ListView(children: [
        for (final s in controller.sources)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: CardBox(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(child: Text(s.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
                  Chip(label: Text(s.status)),
                ]),
                Text(s.description),
                Text(s.license, style: const TextStyle(color: AdminColors.mute, fontSize: 12)),
              ]),
            ),
          ),
        const Text('Weather data by Open-Meteo.com (CC BY 4.0). River discharge: GloFAS / Copernicus Emergency Management Service via Open-Meteo.',
            style: TextStyle(fontSize: 12, color: AdminColors.mute)),
      ]),
    );
  }
}
