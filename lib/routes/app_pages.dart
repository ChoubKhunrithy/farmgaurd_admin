import 'package:get/get.dart';

import '../core/controllers/auth_guard.dart';
import '../screens/alerts/alerts_binding.dart';
import '../screens/alerts/alerts_view.dart';
import '../screens/backtest/backtest_binding.dart';
import '../screens/backtest/backtest_view.dart';
import '../screens/dashboard/dashboard_binding.dart';
import '../screens/dashboard/dashboard_view.dart';
import '../screens/data_sources/data_sources_binding.dart';
import '../screens/data_sources/data_sources_view.dart';
import '../screens/farmer_reports/farmer_reports_binding.dart';
import '../screens/farmer_reports/farmer_reports_view.dart';
import '../screens/login/login_binding.dart';
import '../screens/login/login_view.dart';
import '../screens/risk_map/risk_map_binding.dart';
import '../screens/risk_map/risk_map_view.dart';
import '../screens/settings/settings_binding.dart';
import '../screens/settings/settings_view.dart';
import '../screens/splash_screen/splash_screen_binding.dart';
import '../screens/splash_screen/splash_screen_view.dart';
import 'app_routes.dart';

class AppPages {
  static final List<GetPage<dynamic>> pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreenView(),
      binding: SplashScreenBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.dashboard,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
      middlewares: [AuthGuard()],
    ),
    GetPage(
      name: AppRoutes.riskMap,
      page: () => const RiskMapView(),
      binding: RiskMapBinding(),
      middlewares: [AuthGuard()],
    ),
    GetPage(
      name: AppRoutes.alerts,
      page: () => const AlertsView(),
      binding: AlertsBinding(),
      middlewares: [AuthGuard()],
    ),
    GetPage(
      name: AppRoutes.farmerReports,
      page: () => const FarmerReportsView(),
      binding: FarmerReportsBinding(),
      middlewares: [AuthGuard()],
    ),
    GetPage(
      name: AppRoutes.backtest,
      page: () => const BacktestView(),
      binding: BacktestBinding(),
      middlewares: [AuthGuard()],
    ),
    GetPage(
      name: AppRoutes.dataSources,
      page: () => const DataSourcesView(),
      binding: DataSourcesBinding(),
      middlewares: [AuthGuard()],
    ),
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
      middlewares: [AuthGuard()],
    ),
  ];
}
