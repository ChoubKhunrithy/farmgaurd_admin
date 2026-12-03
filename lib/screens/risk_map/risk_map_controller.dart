import 'package:get/get.dart';

import '../../core/api/services/base_api_service.dart';
import '../../core/api/services/risk_api_service.dart';
import '../../models/risk_model.dart';

class RiskMapController extends GetxController {
  final RiskApiService _api = RiskApiService();
  final RxList<RiskModel> items = <RiskModel>[].obs;
  final RxBool loading = false.obs;
  final RxString error = ''.obs;
  final RxString crop = 'rice'.obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    loading.value = true;
    error.value = '';
    try {
      items.assignAll(await _api.all(crop: crop.value));
    } on ApiException catch (e) {
      error.value = e.message;
    } finally {
      loading.value = false;
    }
  }
}
