import 'dart:ui';

import 'package:flutter/material.dart';
import '../../core/theme/widgets_theme/text_field_theme.dart/glass_text_theme.dart';

class GlassTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;

  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final int maxLines;
  const GlassTextField({
    super.key,
    this.controller,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.onChanged,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          decoration: BoxDecoration(
            color: GlassFieldTheme.glassColor(context),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: GlassFieldTheme.borderColor(context)),
            boxShadow: [GlassFieldTheme.shadow(context)],
          ),
          child: TextFormField(
            controller: controller,
            obscureText: obscureText,
            keyboardType: keyboardType,
            validator: validator,
            onChanged: onChanged,
            maxLines: obscureText ? 1 : maxLines,
            style: textTheme.bodyLarge,
            obscuringCharacter: "*",
            autocorrect: true,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.white),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.white),
              ),
              hintText: hintText,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 18,
              ),
              prefixIcon: prefixIcon != null
                  ? Icon(prefixIcon, color: GlassFieldTheme.iconColor(context))
                  : null,
              suffixIcon: suffixIcon,
            ),
          ),
        ),
      ),
    );
  }
}
