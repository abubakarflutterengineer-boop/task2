import 'package:flutter/material.dart';
import '../../core/constants/accent_colors.dart';

class MorphingDotsIndicator extends StatelessWidget {
  final double page;

  const MorphingDotsIndicator({super.key, required this.page});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeColor = AccentColors.primary;
    final inactiveColor = isDark
        ? Colors.white.withValues(alpha: 0.15)
        : Colors.black.withValues(alpha: 0.08);

    final glowColor = isDark
        ? AccentColors.primary.withValues(alpha: 0.25)
        : AccentColors.primary.withValues(alpha: 0.15);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (i) {
        final active = page.round() == i;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 6),
          width: active ? 26 : 10,
          height: 8,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: active ? activeColor : inactiveColor,
            boxShadow: active
                ? [BoxShadow(color: glowColor, blurRadius: 12, spreadRadius: 1)]
                : null,
          ),
        );
      }),
    );
  }
}
