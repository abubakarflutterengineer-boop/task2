import 'package:flutter/material.dart';

class PasswordVisibilityProvider extends ChangeNotifier {
  bool _passwordObscure = true;
  bool _confirmPasswordObscure = true;

  bool get passwordObscure => _passwordObscure;
  bool get confirmPasswordObscure => _confirmPasswordObscure;

  void togglePassword() {
    _passwordObscure = !_passwordObscure;
    notifyListeners();
  }

  void toggleConfirmPassword() {
    _confirmPasswordObscure = !_confirmPasswordObscure;
    notifyListeners();
  }
}
