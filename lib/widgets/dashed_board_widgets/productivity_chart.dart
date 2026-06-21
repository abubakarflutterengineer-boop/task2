// sections/productivity_chart.dart
import 'package:flutter/material.dart';
import '../../../models/task_model.dart';

class ProductivityChart extends StatelessWidget {
  final List<TaskModel> tasks;

  const ProductivityChart({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    final done = tasks.where((e) => e.isDone).length;
    final total = tasks.length;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white.withValues(alpha: 0.05),
      ),
      child: Text(
        "Completed: $done / $total",
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }
}
