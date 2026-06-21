import 'package:flutter/material.dart';

import '../../../../core/constants/light_colors.dart';
import '../../../../core/constants/dark_colors.dart';

class AnimatedLogo extends StatefulWidget {
  const AnimatedLogo({super.key});

  @override
  State<AnimatedLogo> createState() => _AnimatedLogoState();
}

class _AnimatedLogoState extends State<AnimatedLogo>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  bool _isDark(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.width * 0.30;
    final isDark = _isDark(context);
    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.25)
        : Colors.white.withValues(alpha: 0.30);
    final gradientColors = isDark
        ? [
            Colors.white.withValues(alpha: 0.20),
            Colors.white.withValues(alpha: 0.05),
          ]
        : [
            Colors.white.withValues(alpha: 0.25),
            Colors.white.withValues(alpha: 0.05),
          ];
    final glowColor = isDark
        ? DarkColors.primary.withValues(alpha: 0.45)
        : LightColors.primary.withValues(alpha: 0.50);
    return AnimatedBuilder(
      animation: controller,
      builder: (_, child) {
        return Transform.scale(
          scale: 1 + controller.value * 0.08,
          child: child,
        );
      },
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradientColors,
          ),
          border: Border.all(color: borderColor),
          boxShadow: [
            BoxShadow(color: glowColor, blurRadius: 50, spreadRadius: 4),
          ],
        ),
        child: Icon(
          Icons.task_sharp,
          color: isDark ? Colors.white : Colors.white,
          size: 70,
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
