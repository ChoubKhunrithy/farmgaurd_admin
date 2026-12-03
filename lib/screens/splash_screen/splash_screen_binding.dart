import 'package:get/get.dart';

import 'splash_screen_controller.dart';

class SplashScreenBinding extends Bindings {
  @override
  void dependencies() {
    // put (not lazyPut): the view never reads `controller`, but onReady must run to navigate away.
    Get.put<SplashScreenController>(SplashScreenController());
  }
}
