import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/utils/app_sizes/app_spacing.dart';
import '../../core/utils/providers/password_visibility_provider.dart';
import '../../widgets/app_widgets/app_eye_button.dart';
import '../app_widgets/app_glass_container.dart';
import '../text_fields/glass_text_field.dart';
import '../buttons/glass_button.dart';
import '../../widgets/onboarding_widgets/glass_icon.dart';
import '../../controller/login_controller.dart';

class LoginForm extends StatefulWidget {
  final Future<void> Function(LoginController controller) onLogin;

  const LoginForm({super.key, required this.onLogin});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final controller = LoginController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PasswordVisibilityProvider>();

    return ChangeNotifierProvider.value(
      value: controller,
      child: Consumer<LoginController>(
        builder: (context, ctrl, _) {
          return Column(
            children: [
              AppGlassContainer(
                child: Form(
                  key: ctrl.formKey,
                  child: Column(
                    children: [
                      const GlassIcon(icon: Icons.person),
                      AppSpacing.h24,

                      GlassTextField(
                        controller: ctrl.emailController,
                        hintText: "Email",
                        validator: ctrl.validateEmail,
                      ),

                      AppSpacing.h12,

                      GlassTextField(
                        controller: ctrl.passwordController,
                        hintText: "Password",
                        obscureText: provider.passwordObscure,
                        validator: ctrl.validatePassword,
                        suffixIcon: AppEyeButton(
                          isObscure: provider.passwordObscure,
                          onTap: context
                              .read<PasswordVisibilityProvider>()
                              .togglePassword,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              AppSpacing.h24,

              AppGlassButton(
  text: ctrl.isLoading ? "Logging in..." : "Login",
  icon: Icons.login,
  onPressed: () async {
    if (ctrl.isLoading) return;
    await widget.onLogin(ctrl);
  },
)
            ],
          );
        },
      ),
    );
  }
}