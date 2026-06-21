import 'package:flutter/material.dart';
import 'package:taskmaster/core/utils/app_sizes/app_spacing.dart';
import 'package:taskmaster/core/utils/routes/app_routes_names.dart';
import 'package:taskmaster/widgets/auth_widgets/auth_header.dart';
import '../../widgets/auth_widgets/login_form.dart';
import '../../widgets/app_widgets/animated_back_ground.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  void _goToDashboard() {
    Navigator.pushReplacementNamed(
      context,
      AppRouteName.dashedBoard,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          const Positioned.fill(
            child: AnimatedBackground(),
          ),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 500,
                  ),
                  child: Column(
                    children: [
                      AuthHeader(title: "Wellcome Back", subtitle: "Login to enjoy task Master"),
                      AppSpacing.h20,
                      LoginForm(
                        onLogin: (_) async => _goToDashboard(),
                      ),

                      AppSpacing.h12,

                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            AppRouteName.forgotPassword,
                          );
                        },
                        child: const Text(
                          "Forgot Password?",
                        ),
                      ),

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Don't have Account?",
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pushNamed(
                                context,
                                AppRouteName.register,
                              );
                            },
                            child: const Text(
                              "Create Account",
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}