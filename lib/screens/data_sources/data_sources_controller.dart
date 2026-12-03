import 'package:get/get.dart';

class DataSource {
  const DataSource(this.name, this.status, this.description, this.license);
  final String name;
  final String status; // Used in MVP | To verify | Planned
  final String description;
  final String license;
}

class DataSourcesController extends GetxController {
  final List<DataSource> sources = const [
    DataSource('Open-Meteo Forecast', 'Used in MVP', 'Daily precipitation, 30 days back + 7 ahead', 'CC BY 4.0 - free API is non-commercial'),
    DataSource('Open-Meteo Flood API (GloFAS)', 'Used in MVP', 'River discharge, ~5 km grid', 'CC BY 4.0 - free API is non-commercial'),
    DataSource('Mekong River Commission', 'To verify', 'Water levels (planned)', 'Unknown - verify availability'),
    DataSource('Open Development Cambodia / HDX', 'Planned', 'Boundaries, population, land use', 'Check per dataset'),
  ];
}
