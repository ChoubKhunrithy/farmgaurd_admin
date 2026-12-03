import 'package:get/get.dart';

import '../../core/api/services/admin_api_service.dart';
import '../../core/api/services/base_api_service.dart';
import '../../core/api/services/risk_api_service.dart';
import '../../models/risk_model.dart';

class DashboardController extends GetxController {
  final RiskApiService _risk = RiskApiService();
  final AdminApiService _admin = AdminApiService();

  final RxList<RiskModel> items = <RiskModel>[].obs;
  final RxBool loading = false.obs;
  final RxString error = ''.obs;
  final RxInt pendingReports = (-1).obs; // -1 = unavailable
  final RxInt subscribers = (-1).obs;

  int count(String level) => items.where((e) => e.level == level).length;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    loading.value = true;
    error.value = '';
    try {
      items.assignAll(await _risk.all());
    } on ApiException catch (e) {
      error.value = e.message;
    }
    try {
      final s = await _admin.stats();
      pendingReports.value = ((s['reports'] as Map)['pending'] as num).toInt();
      subscribers.value = (s['telegram_subscribers'] as num).toInt();
    } catch (_) {
      // stats are optional: keep the dashboard usable when the database is unavailable
    }
    loading.value = false;
  }
}
