import 'dart:math';
import 'package:flutter/material.dart';

class FloatingBubbles extends StatefulWidget {
  final int bubbleCount;
  final double opacity;

  const FloatingBubbles({super.key, this.bubbleCount = 55, this.opacity = 1.0});

  @override
  State<FloatingBubbles> createState() => _FloatingBubblesState();
}

class _FloatingBubblesState extends State<FloatingBubbles>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;
  late final List<_Bubble> bubbles;
  @override
  void initState() {
    super.initState();
    bubbles = List.generate(widget.bubbleCount, (_) => _Bubble());
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 25),
    )..repeat();
  }

  bool _isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;
  @override
  Widget build(BuildContext context) {
    final isDark = _isDark(context);
    return Positioned.fill(
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: controller,
          builder: (_, _) {
            return CustomPaint(
              painter: _BubblePainter(
                bubbles: bubbles,
                value: controller.value,
                isDark: isDark,
              ),
              size: Size.infinite,
            );
          },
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

class _Bubble {
  final double x = Random().nextDouble();
  final double size = Random().nextDouble() * 26 + 6;
  final double speed = Random().nextDouble() * 0.35 + 0.15;
  final double offset = Random().nextDouble();
}

class _BubblePainter extends CustomPainter {
  final List<_Bubble> bubbles;
  final double value;
  final bool isDark;

  _BubblePainter({
    required this.bubbles,
    required this.value,
    required this.isDark,
  });

  Paint _paint(Color color) => Paint()
    ..color = color
    ..style = PaintingStyle.fill;

  @override
  void paint(Canvas canvas, Size size) {
    final List<Color> palette = isDark
        ? [
            const Color(0xFF1B2A4A),
            const Color(0xFF22314D),
            const Color(0xFF2A3B5F),
            const Color(0xFF1E2A3A),
          ]
        : [
            const Color(0xFFBFD7FF),
            const Color(0xFFDCEBFF),
            const Color(0xFFFFF1E6),
            const Color(0xFFE6F4FF),
          ];
    final glowColor = isDark
        ? const Color(0x334F7CFF)
        : const Color(0x332563EB);
    final highlight = Colors.white.withValues(alpha: isDark ? 0.10 : 0.20);
    final baseOpacity = isDark ? 0.06 : 0.05;
    for (int i = 0; i < bubbles.length; i++) {
      final b = bubbles[i];
      final dy = ((value + b.offset) * b.speed) % 1.2;
      final position = Offset(
        b.x * size.width,
        size.height - (dy * size.height),
      );
      //main bubble is here
      final bubbleColor = palette[i % palette.length].withValues(
        alpha: baseOpacity,
      );
      canvas.drawCircle(position, b.size, _paint(bubbleColor));
      //glow layer is nere
      canvas.drawCircle(
        position,
        b.size * 1.5,
        _paint(glowColor.withValues(alpha: 0.15)),
      );
      //high reflection
      canvas.drawCircle(
        Offset(position.dx - b.size * 0.3, position.dy - b.size * 0.3),
        b.size * 0.12,
        _paint(highlight),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BubblePainter oldDelegate) {
    return oldDelegate.value != value || oldDelegate.isDark != isDark;
  }
}
