import 'package:flutter/material.dart';
import '../../core/utils/providers/task_provider.dart';
import '../../core/utils/app_sizes/app_radius.dart';

class TaskFilterChips extends StatelessWidget {
  final TaskFilter selected;
  final ValueChanged<TaskFilter> onChanged;

  const TaskFilterChips({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: TaskFilter.values.map((filter) {
          final isActive = filter == selected;

          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: ChoiceChip(
              label: Text(
                filter.name.toUpperCase(),
                style: Theme.of(context).textTheme.titleMedium,
              ),
              selected: isActive,
              onSelected: (_) => onChanged(filter),
              selectedColor: const Color(0xFF3B82F6),
              backgroundColor: Theme.of(
                context,
              ).colorScheme.surfaceContainerHighest,
              shape: RoundedRectangleBorder(
                borderRadius: AppRadius.r12,
                side: BorderSide(
                  color: Theme.of(context).colorScheme.surfaceContainerHigh,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
