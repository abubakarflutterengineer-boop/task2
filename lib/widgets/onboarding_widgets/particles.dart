import 'package:flutter/material.dart';
import 'package:taskmaster/models/particle_model.dart';

class ParticlesLayer extends StatelessWidget {
  final List<ProParticle> particles;
  final List<Offset> bubblePositions;
  const ParticlesLayer({
    super.key,
    required this.particles,
    this.bubblePositions = const [],
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return CustomPaint(
      size: MediaQuery.of(context).size,
      painter: _ParticlePainter(particles, bubblePositions, isDark),
    );
  }
}

class _ParticlePainter extends CustomPainter {
  final List<ProParticle> particles;
  final List<Offset> bubblePositions;
  final bool isDark;
  _ParticlePainter(this.particles, this.bubblePositions, this.isDark);

  @override
  void paint(Canvas canvas, Size size) {
    final List<Color> palette = isDark
        ? [
            const Color(0xFF1E3A8A),
            const Color(0xFF2563EB),
            const Color(0xFF38BDF8),
            const Color(0xFF93C5FD),
          ]
        : [
            const Color(0xFF121826),
            const Color(0xFF1A2232),
            const Color(0xFF232B3D),
            const Color(0xFF2E364A),
          ];

    final glowColor = isDark
        ? const Color(0x331E3A8A)
        : const Color(0x33C7D2FE);
    for (int i = 0; i < particles.length; i++) {
      final p = particles[i];
      final offset = Offset(p.x * size.width, p.y * size.height);
      double proximityBoost = 0.0;
      for (final b in bubblePositions) {
        final dx = (offset.dx / size.width) - b.dx;
        final dy = (offset.dy / size.height) - b.dy;
        final dist = dx * dx + dy * dy;
        if (dist < 0.02) {
          proximityBoost += (0.02 - dist) * 20;
        }
      }
      final glowPaint = Paint()
        ..color = glowColor.withValues(
          alpha: isDark ? 0.25 + proximityBoost : 0.12 + proximityBoost,
        )
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 22);
      canvas.drawCircle(offset, p.size + 10, glowPaint);
      final baseColor = palette[i % palette.length];
      final bubblePaint = Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.3, -0.3),
          radius: 1.0,
          colors: [
            baseColor.withValues(alpha: isDark ? 0.30 : 0.35),
            baseColor.withValues(alpha: isDark ? 0.10 : 0.15),
            Colors.transparent,
          ],
        ).createShader(Rect.fromCircle(center: offset, radius: p.size));
      canvas.drawCircle(offset, p.size, bubblePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _ParticlePainter oldDelegate) {
    return oldDelegate.particles != particles ||
        oldDelegate.isDark != isDark ||
        oldDelegate.bubblePositions != bubblePositions;
  }
}
