import 'package:flutter/material.dart';
import '../../widgets/auth_widgets/forgot_password_form.dart';
import '../../widgets/app_widgets/animated_back_ground.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});

  final TextEditingController email = TextEditingController();

  @override
  Widget build(BuildContext context) {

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
                    children: [ForgotPasswordForm(onReset: () {})],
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
