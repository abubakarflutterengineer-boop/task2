import 'package:flutter/material.dart';

import '../../core/theme/widgets_theme/cards_theme/neumorphic_card_theme.dart';

class NeumorphicCard extends StatefulWidget {
  final Widget child;
  final double borderRadius;
  final EdgeInsets padding;
  final bool enablePressEffect;

  const NeumorphicCard({
    super.key,
    required this.child,
    this.borderRadius = 20,
    this.padding = const EdgeInsets.all(16),
    this.enablePressEffect = true,
  });

  @override
  State<NeumorphicCard> createState() => _NeumorphicCardState();
}

class _NeumorphicCardState extends State<NeumorphicCard> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        if (widget.enablePressEffect) {
          setState(() => isPressed = true);
        }
      },
      onTapUp: (_) {
        if (widget.enablePressEffect) {
          setState(() => isPressed = false);
        }
      },
      onTapCancel: () {
        if (widget.enablePressEffect) {
          setState(() => isPressed = false);
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: widget.padding,
        decoration: BoxDecoration(
          color: NeumorphicCardTheme.background(context),
          borderRadius: BorderRadius.circular(widget.borderRadius),
          boxShadow: isPressed
              ? NeumorphicCardTheme.pressed(context)
              : NeumorphicCardTheme.normal(context),
        ),
        child: widget.child,
      ),
    );
  }
}
