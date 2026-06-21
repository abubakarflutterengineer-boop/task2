import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/utils/app_sizes/app_padding.dart';
import '../../core/utils/app_sizes/app_radius.dart';
import '../../core/utils/app_sizes/app_spacing.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthHeader({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          padding: AppPadding.p16,
          decoration: BoxDecoration(
            borderRadius: AppRadius.r20,
            border: Border.all(color: Colors.white),
          ),
          child: Column(
            children: [
              Text(title, style: Theme.of(context).textTheme.headlineLarge),
              AppSpacing.h6,
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
