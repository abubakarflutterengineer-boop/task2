import 'package:flutter/material.dart';
import 'package:taskmaster/widgets/auth_widgets/auth_header.dart';
import 'package:taskmaster/widgets/cards/neumorphic_card.dart'
    show NeumorphicCard;
import '../app_widgets/app_glass_container.dart';
import '../text_fields/glass_text_field.dart';
import '../buttons/glass_button.dart';
import '../../core/utils/app_sizes/app_spacing.dart';
import '../../core/utils/providers/password_visibility_provider.dart';
import 'package:provider/provider.dart';
import '../../core/utils/providers/auth_provider/auth_provider.dart';
import '../../controller/register_controller.dart';

class RegisterForm extends StatefulWidget {
  final VoidCallback onRegister;

  const RegisterForm({super.key, required this.onRegister});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _controller = RegisterController();
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _name = TextEditingController();
  final TextEditingController _phone = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirm = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final pass = context.watch<PasswordVisibilityProvider>();

    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: NeumorphicCard(
            borderRadius: 14,
            padding: const EdgeInsets.all(10),
            child: InkWell(
              onTap: () => Navigator.pop(context),
              child: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
            ),
          ),
        ),

        AppSpacing.h20,
  AuthHeader(title: "Sign Up", subtitle: "Let's come to join task Master"),
  AppSpacing.h20,
        AppGlassContainer(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                GlassTextField(
                  controller: _name,
                  hintText: "Name",
                  validator: _controller.validateName,
                ),
AppSpacing.h12,
                GlassTextField(
                  controller: _phone,
                  hintText: "Phone",
                  validator: _controller.validatePhone,
                ),
AppSpacing.h12,
                GlassTextField(
                  controller: _email,
                  hintText: "Email",
                  validator: _controller.validateEmail,
                ),
AppSpacing.h12,
                GlassTextField(
                  controller: _password,
                  hintText: "Password",
                  obscureText: pass.passwordObscure,
                ),
AppSpacing.h12,
                GlassTextField(
                  controller: _confirm,
                  hintText: "Confirm Password",
                  obscureText: pass.confirmPasswordObscure,
                ),
              ],
            ),
          ),
        ),

        if (auth.errorMessage != null)
          Text(auth.errorMessage!, style: const TextStyle(color: Colors.red)),

        AppSpacing.h20,

        auth.isLoading
            ? const CircularProgressIndicator()
            : AppGlassButton(
                text: "Register",
                icon: Icons.login,
                onPressed: () async {
                  if (!_formKey.currentState!.validate()) return;

                  final success = await context
                      .read<AuthProvider>()
                      .registerUser(
                        name: _name.text,
                        email: _email.text,
                        phone: _phone.text,
                        password: _password.text,
                      );

                  if (success) {
                    widget.onRegister();
                  }
                },
              ),
      ],
    );
  }
}
