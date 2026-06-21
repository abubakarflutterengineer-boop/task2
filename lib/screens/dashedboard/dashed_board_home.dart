import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/utils/providers/task_provider.dart';
import '../../widgets/app_widgets/animated_back_ground.dart';

import '../../widgets/dashed_board_widgets/header_section.dart';
import '../../widgets/dashed_board_widgets/productivity_chart.dart';
import '../../widgets/dashed_board_widgets/task_filter.dart';
import '../../widgets/dashed_board_widgets/insight_sections.dart';

class DashboardHome extends StatelessWidget {
  const DashboardHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(child: AnimatedBackground()),
        SafeArea(
          child: Consumer<TaskProvider>(
            builder: (context, provider, _) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HeaderSection(),
                    const SizedBox(height: 20),

                    ProductivityChart(tasks: provider.tasks),

                    const SizedBox(height: 20),

                    TaskFilterChips(
                      selected: provider.filter,
                      onChanged: provider.setFilter,
                    ),

                    const SizedBox(height: 20),

                    const InsightsSection(),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
