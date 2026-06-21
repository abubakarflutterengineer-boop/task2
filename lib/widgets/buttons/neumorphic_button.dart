import 'package:flutter/material.dart';
import '../../core/theme/widgets_theme/buttons_theme/neumorphic_button_theme.dart';

class AppNeumorphicButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double height;
  final double borderRadius;
  final bool isBackButton;

  const AppNeumorphicButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.height = 60,
    this.borderRadius = 18,
    this.isBackButton = false,
  });

  @override
  State<AppNeumorphicButton> createState() => _AppNeumorphicButtonState();
}

class _AppNeumorphicButtonState extends State<AppNeumorphicButton> {
  bool isPressed = false;

  void _handleTap(BuildContext context) {
    if (widget.isBackButton) {
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    } else {
      widget.onPressed?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => isPressed = true),
      onTapUp: (_) {
        setState(() => isPressed = false);
        _handleTap(context);
      },
      onTapCancel: () => setState(() => isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        height: widget.height,
        decoration: BoxDecoration(
          color: NeumorphicButtonTheme.background(context),
          borderRadius: BorderRadius.circular(widget.borderRadius),
          boxShadow: isPressed
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    offset: const Offset(2, 2),
                    blurRadius: 4,
                  ),
                ]
              : NeumorphicButtonTheme.normal(context),
        ),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                Icon(
                  widget.icon,
                  color: NeumorphicButtonTheme.iconColor(context),
                ),
                const SizedBox(width: 10),
              ],
              Text(
                widget.text,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: NeumorphicButtonTheme.textColor(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
