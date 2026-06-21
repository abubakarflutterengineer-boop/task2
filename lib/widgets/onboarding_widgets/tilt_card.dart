import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/utils/app_sizes/app_radius.dart';
import '../../core/utils/app_sizes/app_padding.dart';

class TiltCard extends StatelessWidget {
  final Widget child;
  const TiltCard({super.key, required this.child});
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardWidth = size.width * 0.88;
    final cardHeight = size.height * 0.50;
    final glassGradient = isDark
        ? [
            Colors.white.withValues(alpha: 0.10),
            Colors.white.withValues(alpha: 0.04),
          ]
        : [
            Colors.white.withValues(alpha: 0.55),
            Colors.white.withValues(alpha: 0.15),
          ];
    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.10)
        : Colors.white.withValues(alpha: 0.22);
    final shadowColor = isDark
        ? Colors.black.withValues(alpha: 0.35)
        : Colors.black.withValues(alpha: 0.20);
    return SizedBox(
      width: cardWidth,
      height: cardHeight,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(36),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: isDark ? 28 : 22,
            sigmaY: isDark ? 28 : 22,
          ),
          child: Container(
            padding: AppPadding.p24,
            decoration: BoxDecoration(
              borderRadius: AppRadius.r32,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: glassGradient,
              ),
              border: Border.all(color: borderColor, width: 1.2),
              boxShadow: [
                BoxShadow(
                  color: shadowColor,
                  blurRadius: 40,
                  offset: const Offset(0, 18),
                ),
              ],
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
