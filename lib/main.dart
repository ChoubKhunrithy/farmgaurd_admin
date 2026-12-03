import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'constants/admin_colors.dart';
import 'core/controllers/app_bindings.dart';
import 'l10n/app_translation.dart';
import 'l10n/localization_service.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FarmGuardAdminApp());
}

class FarmGuardAdminApp extends StatelessWidget {
  const FarmGuardAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'FarmGuard KH Admin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: AdminColors.deep, primary: AdminColors.deep),
        scaffoldBackgroundColor: AdminColors.bg,
        textTheme: GoogleFonts.kantumruyProTextTheme(),
      ),
      translations: AppTranslation(),
      locale: LocalizationService.kmLocale,
      fallbackLocale: LocalizationService.enLocale,
      initialBinding: AppBindings(),
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
    );
  }
}
