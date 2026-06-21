import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/theme/widgets_theme/buttons_theme/glass_button_theme.dart';

class AppGlassButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData? icon;
  final double height;
  final double borderRadius;
  final bool isLoading;
  const AppGlassButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.height = 58,
    this.borderRadius = 18,
    this.isLoading = false,
  });

  @override
  State<AppGlassButton> createState() => _AppGlassButtonState();
}

class _AppGlassButtonState extends State<AppGlassButton> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() => isPressed = true);
      },
      onTapUp: (_) {
        setState(() => isPressed = false);

        if (!widget.isLoading) {
          widget.onPressed();
        }
      },
      onTapCancel: () {
        setState(() => isPressed = false);
      },
      child: AnimatedScale(
        scale: isPressed ? 0.97 : 1,
        duration: const Duration(milliseconds: 120),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: widget.height,
              decoration: BoxDecoration(
                gradient: GlassButtonTheme.gradient(context),
                color: GlassButtonTheme.background(context),
                borderRadius: BorderRadius.circular(widget.borderRadius),
                border: Border.all(color: GlassButtonTheme.border(context)),
                boxShadow: GlassButtonTheme.shadow(context),
              ),
              child: Center(
                child: widget.isLoading
                    ? SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: GlassButtonTheme.iconColor(context),
                        ),
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (widget.icon != null) ...[
                            Icon(
                              widget.icon,
                              size: 20,
                              color: GlassButtonTheme.iconColor(context),
                            ),
                            const SizedBox(width: 10),
                          ],
                          Text(
                            widget.text,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
