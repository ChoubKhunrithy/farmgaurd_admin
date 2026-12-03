import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constants/admin_colors.dart';
import '../core/controllers/auth_controller.dart';
import '../routes/app_routes.dart';

class _NavItem {
  const _NavItem(this.route, this.icon, this.labelKey);
  final String route;
  final IconData icon;
  final String labelKey;
}

const List<_NavItem> _items = [
  _NavItem(AppRoutes.dashboard, Icons.dashboard_outlined, 'nav_dashboard'),
  _NavItem(AppRoutes.riskMap, Icons.map_outlined, 'nav_risk_map'),
  _NavItem(AppRoutes.alerts, Icons.notifications_outlined, 'nav_alerts'),
  _NavItem(AppRoutes.farmerReports, Icons.campaign_outlined, 'nav_farmer_reports'),
  _NavItem(AppRoutes.backtest, Icons.history, 'nav_backtest'),
  _NavItem(AppRoutes.dataSources, Icons.storage_outlined, 'nav_data_sources'),
  _NavItem(AppRoutes.settings, Icons.settings_outlined, 'nav_settings'),
];

/// Sidebar + content frame used by every signed-in screen.
class AdminShell extends StatelessWidget {
  const AdminShell({super.key, required this.route, required this.titleKey, required this.child, this.actions = const []});

  final String route;
  final String titleKey;
  final Widget child;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          _Sidebar(current: route),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(titleKey.tr,
                            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AdminColors.deep)),
                      ),
                      ...actions,
                    ],
                  ),
                  const SizedBox(height: 24),
                  Expanded(child: child),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Sidebar extends StatelessWidget {
  const _Sidebar({required this.current});
  final String current;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      color: AdminColors.deep,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(children: [
            CircleAvatar(backgroundColor: AdminColors.aqua, child: Icon(Icons.water_drop, color: Colors.white)),
            SizedBox(width: 10),
            Text('FarmGuard KH', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          ]),
          const SizedBox(height: 24),
          for (final item in _items)
            _NavTile(item: item, selected: item.route == current),
          const Spacer(),
          TextButton.icon(
            onPressed: () => Get.find<AuthController>().logout(),
            icon: const Icon(Icons.logout, color: Color(0xFFB9D3D8)),
            label: Text('logout'.tr, style: const TextStyle(color: Color(0xFFB9D3D8))),
          ),
        ],
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({required this.item, required this.selected});
  final _NavItem item;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: selected ? const Color(0xFF1B5666) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: selected ? null : () => Get.offNamed(item.route),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(children: [
              Icon(item.icon, size: 20, color: selected ? Colors.white : const Color(0xFFB9D3D8)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(item.labelKey.tr,
                    style: TextStyle(
                        color: selected ? Colors.white : const Color(0xFFB9D3D8),
                        fontWeight: selected ? FontWeight.w600 : FontWeight.w500)),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
