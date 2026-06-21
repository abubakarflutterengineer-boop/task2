import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ForgotPasswordController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  String? validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) {
      return 'Please enter your email';
    }
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
    if (!emailRegex.hasMatch(email)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  Future<String?> sendResetLink() async {
    if (!(formKey.currentState?.validate() ?? false)) {
      return 'Please enter a valid email';
    }
    final email = emailController.text.trim();
    try {
      await _auth.sendPasswordResetEmail(email: email);
      debugPrint('Password reset email sent successfully to: $email');
      return null;
    } on FirebaseAuthException catch (e) {
      debugPrint('FirebaseAuthException: ${e.code}');
      debugPrint('Firebase Message: ${e.message}');
      switch (e.code) {
        case 'user-not-found':
          return 'No account found with this email address';
        case 'invalid-email':
          return 'The email address is invalid';
        case 'too-many-requests':
          return 'Too many requests. Please try again later';
        default:
          return e.message ?? 'Failed to send reset email';
      }
    } catch (e) {
      debugPrint('Unexpected Error: $e');
      return 'Something went wrong. Please try again.';
    }
  }

  void dispose() {
    emailController.dispose();
  }
}
