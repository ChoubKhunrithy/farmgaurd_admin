import 'package:get/get.dart';

import 'farmer_reports_controller.dart';

class FarmerReportsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FarmerReportsController>(() => FarmerReportsController());
  }
}
