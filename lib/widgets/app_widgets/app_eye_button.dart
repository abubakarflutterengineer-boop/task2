import 'package:flutter/material.dart';
class AppEyeButton extends StatelessWidget {
  final bool isObscure;
  final VoidCallback onTap;

  const AppEyeButton({super.key, required this.isObscure, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(
        isObscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
      ),
    );
  }
}
