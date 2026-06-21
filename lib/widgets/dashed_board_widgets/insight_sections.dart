import 'package:flutter/material.dart';

import '../../core/utils/app_sizes/app_padding.dart';
import '../../core/utils/app_sizes/app_spacing.dart';
import '../cards/neumorphic_card.dart';

class InsightsSection extends StatelessWidget {
  const InsightsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return NeumorphicCard(
      borderRadius: 24,
      padding: AppPadding.p20,
      enablePressEffect: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Insights",
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),

          AppSpacing.h12,

          Row(
            children: [
              Expanded(
                child: _buildCard(
                  context,
                  title: "Productivity",
                  value: "78%",
                  icon: Icons.trending_up,
                  color: const Color(0xFF3B82F6),
                ),
              ),

              AppSpacing.w12,

              Expanded(
                child: _buildCard(
                  context,
                  title: "Completed",
                  value: "12",
                  icon: Icons.check_circle,
                  color: const Color(0xFF22C55E),
                ),
              ),
            ],
          ),

          AppSpacing.h12,

          Row(
            children: [
              Expanded(
                child: _buildCard(
                  context,
                  title: "Pending",
                  value: "5",
                  icon: Icons.pending_actions,
                  color: const Color(0xFFF59E0B),
                ),
              ),

              AppSpacing.w12,

              Expanded(
                child: _buildCard(
                  context,
                  title: "Overdue",
                  value: "2",
                  icon: Icons.warning,
                  color: const Color(0xFFEF4444),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCard(
    BuildContext context, {
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return NeumorphicCard(
      borderRadius: 16,
      padding: AppPadding.p16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),

          AppSpacing.h12,

          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),

          AppSpacing.h4,

          Text(title, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
