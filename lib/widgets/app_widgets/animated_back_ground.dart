import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/utils/providers/theme_provider.dart';
import '../gradients/app_gradients.dart';
import '../splash_widgets/floating_bubbles.dart';
import '../app_widgets/glow_orb.dart';

class AnimatedBackground extends StatelessWidget {
  const AnimatedBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeProvider>().isDark;

    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(gradient: AppGradient.background(context)),
        ),
        Positioned(
          top: -80,
          left: -60,
          child: GlowOrb(
            size: 260,
            colors: isDark
                ? [
                    const Color(0xFF66BB6A).withValues(alpha: 0.25),
                    const Color(0xFF2D6A4F).withValues(alpha: 0.05),
                  ]
                : [
                    const Color(0xFFFF8C42).withValues(alpha: 0.25),
                    const Color(0xFFFFB26B).withValues(alpha: 0.05),
                  ],
          ),
        ),
        Positioned(
          top: 120,
          right: -80,
          child: GlowOrb(
            size: 220,
            colors: isDark
                ? [
                    const Color(0xFF81C784).withValues(alpha: 0.18),
                    const Color(0xFF1B4332).withValues(alpha: 0.04),
                  ]
                : [
                    const Color(0xFF52B788).withValues(alpha: 0.18),
                    const Color(0xFF2D6A4F).withValues(alpha: 0.04),
                  ],
          ),
        ),
        Positioned(
          bottom: -100,
          left: 40,
          child: GlowOrb(
            size: 300,
            colors: isDark
                ? [Colors.black.withValues(alpha: 0.35), Colors.transparent]
                : [Colors.black.withValues(alpha: 0.15), Colors.transparent],
          ),
        ),
        Positioned(
          bottom: 100,
          right: -60,
          child: GlowOrb(
            size: 240,
            colors: isDark
                ? [
                    const Color(0xFF0F172A).withValues(alpha: 0.9),
                    Colors.transparent,
                  ]
                : [
                    const Color(0xFF1A1D1F).withValues(alpha: 0.4),
                    Colors.transparent,
                  ],
          ),
        ),
        const FloatingBubbles(),
      ],
    );
  }
}
