import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginController extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  bool isLoading = false;
  String? errorMessage;
  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email is required";
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Password is required";
    }
    return null;
  }
  void _setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }
  Future<bool> login() async {
    if (!(formKey.currentState?.validate() ?? false)) {
      errorMessage = "Please fill all fields";
      notifyListeners();
      return false;
    }

    try {
      _setLoading(true);
      errorMessage = null;

      await _auth.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      _setLoading(false);
      return true;
    } on FirebaseAuthException catch (e) {
      _setLoading(false);

      errorMessage = switch (e.code) {
        "user-not-found" => "No account found with this email",
        "wrong-password" => "Incorrect password",
        "invalid-email" => "Invalid email address",
        "too-many-requests" => "Too many attempts. Try again later",
        _ => e.message ?? "Login failed",
      };

      notifyListeners();
      return false;
    } catch (e) {
      _setLoading(false);
      errorMessage = "Something went wrong";
      notifyListeners();
      return false;
    }
  }
  void clearFields() {
    emailController.clear();
    passwordController.clear();
  }
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}