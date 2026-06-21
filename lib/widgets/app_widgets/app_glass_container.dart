import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/theme/widgets_theme/container_theme/glass_container_theme.dart';

class AppGlassContainer extends StatefulWidget {
  final Widget child;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final double? width;
  final double? height;
  final bool enableHover;
  final bool enableGlow;
  const AppGlassContainer({
    super.key,
    required this.child,
    this.borderRadius = 24,
    this.padding = const EdgeInsets.all(20),
    this.margin = EdgeInsets.zero,
    this.width,
    this.height,
    this.enableHover = true,
    this.enableGlow = true,
  });
  @override
  State<AppGlassContainer> createState() => _AppGlassContainerState();
}

class _AppGlassContainerState extends State<AppGlassContainer> {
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
        duration: const Duration(milliseconds: 250),
        scale: isHovered ? 1.02 : 1.0,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: widget.width,
          height: widget.height,
          margin: widget.margin,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            boxShadow: [
              ...GlassContainerTheme.shadow(context),
              if (widget.enableGlow && isHovered)
                BoxShadow(
                  color: GlassContainerTheme.glowColor(context),
                  blurRadius: 30,
                  spreadRadius: 3,
                ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: Container(
                padding: widget.padding,
                decoration: BoxDecoration(
                  color: GlassContainerTheme.background(context),
                  gradient: GlassContainerTheme.gradient(context),
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  border: Border.all(
                    color: GlassContainerTheme.border(context),
                  ),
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
