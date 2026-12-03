import 'package:flutter/material.dart';

import '../constants/admin_colors.dart';

class CardBox extends StatelessWidget {
  const CardBox({super.key, required this.child, this.padding = const EdgeInsets.all(20)});
  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AdminColors.line),
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }
}
