import 'package:flutter/material.dart';

class AccentColors {
  AccentColors._();
  static const Color primary = Color(0xFF1F8A8A);
  static const Color soft = Color(0xFF5FC2C2);
  static const Color deep = Color(0xFF146C6C);
  static const Color neutral = Color(0xFF7C8A93);
  static const Color highlight = Color(0xFFE36B5B);
  static const Color highlightSoft = Color(0xFFFF8A7A);
  static const Color border = Color(0xFF2F3A40);
  static const Color glow = Color(0x221F8A8A);
  static const Color tint = Color(0x0D1F8A8A);
  static const LinearGradient lightBackgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFFF7ED), 
      Color(0xFFEAF6F6),
      Color(0xFFFDF3EF),
    ],
  );
  static const LinearGradient darkBackgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF070B14), 
      Color(0xFF0B1630), 
      Color(0xFF111B3A), 
    ],
  );
  static const List<List<Color>> bubbleGradients = [
    // teal glow bubble
    [Color(0x331F8A8A), Color(0x001F8A8A)],

    // soft aqua bubble
    [Color(0x335FC2C2), Color(0x005FC2C2)],

    // coral energy bubble
    [Color(0x33E36B5B), Color(0x00E36B5B)],

    // neutral glass bubble
    [Color(0x337C8A93), Color(0x007C8A93)],
  ];
  static const LinearGradient glassGlow = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0x221F8A8A), Color(0x11FFFFFF), Color(0x0D5FC2C2)],
  );
  static const LinearGradient ctaGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFFE36B5B), Color(0xFFFF8A7A)],
  );
}
