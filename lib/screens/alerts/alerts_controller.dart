import 'package:get/get.dart';

import '../../core/api/services/base_api_service.dart';
import '../../core/api/services/risk_api_service.dart';
import '../../models/risk_model.dart';

class AlertsController extends GetxController {
  final RiskApiService _api = RiskApiService();
  final RxList<RiskModel> suggestions = <RiskModel>[].obs;
  final RxBool loading = false.obs;
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    loading.value = true;
    error.value = '';
    try {
      final all = await _api.all();
      suggestions.assignAll(all.where((r) => r.level != 'low'));
    } on ApiException catch (e) {
      error.value = e.message;
    } finally {
      loading.value = false;
    }
  }
}
