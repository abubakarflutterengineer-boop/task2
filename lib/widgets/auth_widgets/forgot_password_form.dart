import 'package:flutter/material.dart';
import 'package:taskmaster/core/utils/app_sizes/app_spacing.dart';
import '../cards/neumorphic_card.dart';
import '../text_fields/glass_text_field.dart';
import '../onboarding_widgets/glass_icon.dart';
import '../app_widgets/app_glass_container.dart';
import '../buttons/glass_button.dart';
import '../auth_widgets/auth_header.dart';
import '../../core/constants/app_strings.dart';

class ForgotPasswordForm extends StatelessWidget {
  final TextEditingController emialcontroller = TextEditingController();
  final VoidCallback onReset;
  ForgotPasswordForm({super.key, required this.onReset});

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: NeumorphicCard(
              borderRadius: 14,
              padding: const EdgeInsets.all(10),
              child: InkWell(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
              ),
            ),
          ),
          AppSpacing.h40,
          AuthHeader(
            title: AppStrings.titleReset,
            subtitle: AppStrings.subTitle,
          ),
          AppSpacing.h48,
          AppGlassContainer(
            child: Column(
              children: [
                GlassIcon(icon: Icons.password_sharp),
                AppSpacing.h32,
                GlassTextField(
                  hintText: AppStrings.enterEmail,
                  prefixIcon: Icons.email_sharp,
                  controller: emialcontroller,
                ),
              ],
            ),
          ),
          AppSpacing.h48,
          AppGlassButton(text: AppStrings.sendReset, onPressed: onReset),
        ],
      ),
    );
  }
}
