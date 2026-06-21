import 'package:flutter/material.dart';

class AppDivider extends StatelessWidget {
  final String text;

  const AppDivider({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Expanded(
          child: Divider(
            thickness: 1,
            color: colors.outline.withValues(alpha: 0.4),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            style: textTheme.bodyMedium?.copyWith(
              color: colors.outline,
              fontWeight: FontWeight.w500,
            ),
            text,
          ),
        ),
        Expanded(
          child: Divider(
            thickness: 1,
            color: colors.outline.withValues(alpha: 0.4),
          ),
        ),
      ],
    );
  }
}
