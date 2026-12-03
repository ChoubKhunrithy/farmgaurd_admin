import 'package:get/get.dart';

import 'risk_map_controller.dart';

class RiskMapBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RiskMapController>(() => RiskMapController());
  }
}
