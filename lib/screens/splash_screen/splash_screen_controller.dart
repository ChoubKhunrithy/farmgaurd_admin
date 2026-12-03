import 'package:get/get.dart';

import '../../core/controllers/auth_controller.dart';
import '../../routes/app_routes.dart';

class SplashScreenController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    _boot();
  }

  Future<void> _boot() async {
    final ok = await Get.find<AuthController>().restore();
    Get.offAllNamed(ok ? AppRoutes.dashboard : AppRoutes.login);
  }
}
