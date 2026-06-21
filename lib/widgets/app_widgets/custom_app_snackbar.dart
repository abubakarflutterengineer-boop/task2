import 'package:flutter/material.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';

class CustomAppSnackBar {
  static void show(BuildContext context, String message) {
    showToast(
      message,
      context: context,
      backgroundColor: Theme.of(context).colorScheme.onPrimary,
      textStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      animation: StyledToastAnimation.scale,
      reverseAnimation: StyledToastAnimation.scale,
      position: StyledToastPosition.top,
      animDuration: const Duration(milliseconds: 600),
      duration: const Duration(seconds: 3),
      fullWidth: true,
      curve: Curves.easeInToLinear,
      borderRadius: BorderRadius.circular(25),
    );
  }
}
