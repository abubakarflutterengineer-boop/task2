import 'package:flutter/material.dart';
import 'package:taskmaster/core/constants/app_strings.dart';
import '../../core/utils/app_sizes/app_spacing.dart';
import '../../core/utils/app_sizes/app_padding.dart';
import '../../core/utils/app_sizes/app_radius.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [const Color(0xFF0F172A), const Color(0xFF111C33)]
              : [const Color(0xFFFFFFFF), const Color(0xFFF3F6FA)],
        ),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.06)
              : Colors.black.withValues(alpha: 0.05),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: size.width * 0.12,
            height: size.width * 0.12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: isDark
                    ? [const Color(0xFF2563EB), const Color(0xFF1E3A8A)]
                    : [const Color(0xFF60A5FA), const Color(0xFF3B82F6)],
              ),
            ),

            child: const Icon(Icons.person, color: Colors.white),
          ),
          AppSpacing.h20,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.goodMorn,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                AppSpacing.h4,
                Text(
                  AppStrings.taskDash,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Container(
            padding: AppPadding.h12,
            decoration: BoxDecoration(
              borderRadius: AppRadius.r10,
              color: isDark
                  ? Colors.white.withValues(alpha: 0.06)
                  : Colors.black.withValues(alpha: 0.04),
            ),
            child: const Icon(Icons.notifications_none),
          ),
        ],
      ),
    );
  }
}
