import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/utils/providers/bottom_nav_provider.dart';
import '../../core/utils/providers/task_provider.dart';
import '../tasks/all_tasks_screen.dart';
import '../dashedboard/dashed_board_home.dart';

import '../../widgets/navigation/custom_bottom_nav.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();

    pages = const [
      DashboardHome(),
      AllTasksScreen(),
      Center(child: Text('Calendar')),
      Center(child: Text('Statistics')),
      Center(child: Text('Profile')),
    ];

    Future.microtask(() {
      context.read<TaskProvider>().fetchTasks();
    });
  }

  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavProvider>();

    return Scaffold(
      extendBody: true,

      body: IndexedStack(index: nav.index, children: pages),

      bottomNavigationBar: const CustomBottomNav(),
    );
  }
}
