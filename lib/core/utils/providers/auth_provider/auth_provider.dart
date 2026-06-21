import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  bool isLoading = false;
  String? errorMessage;

  User? get currentUser => _auth.currentUser;

  Future<bool> registerUser({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      final UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      final User? user = userCredential.user;

      if (user == null) {
        throw Exception("User creation failed");
      }

      await _firestore.collection("users").doc(user.uid).set({
        "uid": user.uid,
        "name": name.trim(),
        "email": email.trim(),
        "phone": phone.trim(),
        "createdAt": Timestamp.now(),
      });

      clearFields();

      isLoading = false;
      notifyListeners();

      return true;
    } on FirebaseAuthException catch (e) {
      isLoading = false;

      switch (e.code) {
        case "email-already-in-use":
          errorMessage = "Email already exists";
          break;

        case "invalid-email":
          errorMessage = "Invalid email address";
          break;

        case "weak-password":
          errorMessage = "Password is too weak";
          break;

        default:
          errorMessage = e.message ?? "Registration failed";
      }

      notifyListeners();
      return false;
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      isLoading = false;
      notifyListeners();

      return true;
    } on FirebaseAuthException catch (e) {
      isLoading = false;

      switch (e.code) {
        case "user-not-found":
          errorMessage = "User not found";
          break;

        case "wrong-password":
          errorMessage = "Wrong password";
          break;

        case "invalid-email":
          errorMessage = "Invalid email";
          break;

        case "invalid-credential":
          errorMessage = "Invalid email or password";
          break;

        default:
          errorMessage = e.message ?? "Login failed";
      }

      notifyListeners();
      return false;
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }
  Future<void> logout() async {
    await _auth.signOut();
  }
  void clearFields() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    passwordController.clear();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}