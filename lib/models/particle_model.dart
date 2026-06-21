import 'dart:math';
import 'package:flutter/material.dart';

class ProParticle {
  double x;
  double y;
  double vx;
  double vy;
  double size;

  ProParticle(this.x, this.y, this.vx, this.vy, this.size);

  factory ProParticle.random() {
    final r = Random();

    return ProParticle(
      r.nextDouble(),
      r.nextDouble(),
      (r.nextDouble() - 0.5) * 0.006,
      (r.nextDouble() - 0.5) * 0.006,
      3 + r.nextDouble() * 14,
    );
  }

  void update({required double wind, required List<Offset> bubblePositions}) {
    double fx = 0;
    double fy = 0;
    for (final b in bubblePositions) {
      final dx = b.dx - x;
      final dy = b.dy - y;

      final dist = sqrt(dx * dx + dy * dy);

      if (dist < 0.0001) continue;
      if (dist < 0.25) {
        final force = (0.25 - dist) * 0.01;

        fx += dx / dist * force;
        fy += dy / dist * force;
      }
      if (dist < 0.08) {
        final repel = (0.08 - dist) * 0.03;

        fx -= dx / dist * repel;
        fy -= dy / dist * repel;
      }
    }
    fx += wind * 0.004;
    fy += wind * 0.002;
    vx += fx;
    vy += fy;

    // damping (stability)
    vx *= 0.94;
    vy *= 0.94;

    x += vx;
    y += vy;

    if (x > 1) x = 0;
    if (x < 0) x = 1;
    if (y > 1) y = 0;
    if (y < 0) y = 1;
  }
}
