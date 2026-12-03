import 'package:get/get.dart';

import '../../core/api/services/base_api_service.dart';
import '../../core/api/services/reports_api_service.dart';
import '../../models/report_model.dart';

class FarmerReportsController extends GetxController {
  final ReportsApiService _api = ReportsApiService();
  final RxList<ReportModel> items = <ReportModel>[].obs;
  final RxString status = 'pending'.obs;
  final RxBool loading = false.obs;
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  void select(String value) {
    status.value = value;
    load();
  }

  Future<void> load() async {
    loading.value = true;
    error.value = '';
    try {
      items.assignAll(await _api.list(status.value));
    } on ApiException catch (e) {
      error.value = e.message;
    } finally {
      loading.value = false;
    }
  }

  Future<void> moderate(ReportModel report, String newStatus) async {
    try {
      await _api.setStatus(report.id, newStatus);
      items.removeWhere((r) => r.id == report.id);
    } on ApiException catch (e) {
      error.value = e.message;
    }
  }
}
