import 'dart:ui';
import 'package:flutter/material.dart';

class GlowOrb extends StatelessWidget {
  final double size;
  final List<Color> colors;
  const GlowOrb({super.key, required this.size, required this.colors});
  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: colors, stops: const [0.0, 1.0]),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
          child: Container(color: Colors.transparent),
        ),
      ),
    );
  }
}
