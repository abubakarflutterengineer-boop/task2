import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/theme/widgets_theme/cards_theme/glass_card_theme.dart';

class GlassCard extends StatefulWidget {
  final Widget child;
  final double borderRadius;
  final EdgeInsets padding;
  final EdgeInsets margin;
  final bool enableHover;

  const GlassCard({
    super.key,
    required this.child,
    this.borderRadius = 20,
    this.padding = const EdgeInsets.all(16),
    this.margin = EdgeInsets.zero,
    this.enableHover = true,
  });

  @override
  State<GlassCard> createState() => _GlassCardState();
}

class _GlassCardState extends State<GlassCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        if (widget.enableHover) {
          setState(() => isHovered = true);
        }
      },
      onExit: (_) {
        if (widget.enableHover) {
          setState(() => isHovered = false);
        }
      },
      child: AnimatedScale(
        duration: const Duration(milliseconds: 200),
        scale: isHovered ? 1.02 : 1.0,
        child: Container(
          margin: widget.margin,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: widget.padding,
                decoration: BoxDecoration(
                  color: GlassCardTheme.background(context),
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  border: Border.all(color: GlassCardTheme.border(context)),
                  boxShadow: [
                    ...GlassCardTheme.shadow(context),

                    if (isHovered)
                      BoxShadow(
                        color: GlassCardTheme.glow(context),
                        blurRadius: 25,
                        spreadRadius: 2,
                      ),
                  ],
                ),
                child: widget.child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
