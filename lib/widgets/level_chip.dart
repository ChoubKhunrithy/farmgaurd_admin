import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constants/admin_colors.dart';

/// Colored pill for low | medium | high.
class LevelChip extends StatelessWidget {
  const LevelChip({super.key, required this.level});
  final String level;

  @override
  Widget build(BuildContext context) {
    final color = AdminColors.forLevel(level);
    final dark = level == 'medium';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
      child: Text(level.tr,
          style: TextStyle(color: dark ? AdminColors.ink : Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
    );
  }
}
