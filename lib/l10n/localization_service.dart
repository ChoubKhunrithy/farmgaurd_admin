import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LocalizationService {
  static const Locale enLocale = Locale('en', 'US');
  static const Locale kmLocale = Locale('km', 'KH');

  static bool get isKhmer => Get.locale?.languageCode == 'km';

  static void toggle() => Get.updateLocale(isKhmer ? enLocale : kmLocale);
}
