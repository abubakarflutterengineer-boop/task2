import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../widgets/auth_widgets/register_form.dart';
import '../../widgets/app_widgets/animated_back_ground.dart';
import '../../core/utils/routes/app_routes_names.dart';
import '../../core/utils/providers/auth_provider/auth_provider.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  void _showSnackBar(BuildContext context, String message, bool isError) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          const Positioned.fill(child: AnimatedBackground()),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 500),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      RegisterForm(
                        onRegister: () async {
                          // 👉 Get data from form inside provider (recommended)
                          final success = await context
                              .read<AuthProvider>()
                              .registerUser(
                                name: context
                                    .read<AuthProvider>()
                                    .nameController
                                    .text,
                                email: context
                                    .read<AuthProvider>()
                                    .emailController
                                    .text,
                                phone: context
                                    .read<AuthProvider>()
                                    .phoneController
                                    .text,
                                password: context
                                    .read<AuthProvider>()
                                    .passwordController
                                    .text,
                              );

                          if (!context.mounted) return;

                          if (success) {
                            _showSnackBar(
                              context,
                              "Account created successfully",
                              false,
                            );

                            Navigator.pushReplacementNamed(
                              context,
                              AppRouteName.taskDetails,
                            );
                          } else {
                            _showSnackBar(
                              context,
                              auth.errorMessage ?? "Registration failed",
                              true,
                            );
                          }
                        },
                      ),

                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Already Have An Account?"),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text(
                              "Login",
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                        ],
                      ),

                      if (auth.isLoading)
                        const Padding(
                          padding: EdgeInsets.only(top: 20),
                          child: CircularProgressIndicator(),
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
