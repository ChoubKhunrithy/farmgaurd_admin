import 'package:get/get.dart';

import '../../l10n/localization_service.dart';

class SettingsController extends GetxController {
  final RxBool khmer = LocalizationService.isKhmer.obs;

  void toggleLanguage() {
    LocalizationService.toggle();
    khmer.value = LocalizationService.isKhmer;
  }
}
