import 'package:get/get.dart';

import 'backtest_controller.dart';

class BacktestBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BacktestController>(() => BacktestController());
  }
}
