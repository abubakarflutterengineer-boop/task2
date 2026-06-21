// lib/screens/tasks/all_tasks_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/utils/providers/task_provider.dart';

import '../../widgets/app_widgets/animated_back_ground.dart';
import '../../widgets/cards/glass_card.dart';

import 'create_task_screen.dart';
import '../tasks/task_detials_screen.dart';

class AllTasksScreen extends StatelessWidget {
  const AllTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: AnimatedBackground()),

          SafeArea(
            child: Consumer<TaskProvider>(
              builder: (context, provider, child) {
                final tasks = provider.tasks;

                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Text(
                            "All Tasks",
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),

                          const Spacer(),

                          FloatingActionButton.small(
                            heroTag: "addTask",
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const CreateTaskScreen(),
                                ),
                              );
                            },
                            child: const Icon(Icons.add),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: tasks.isEmpty
                          ? const Center(child: Text("No Tasks Found"))
                          : ListView.builder(
                              physics: const BouncingScrollPhysics(),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              itemCount: tasks.length,
                              itemBuilder: (context, index) {
                                final task = tasks[index];

                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 14),
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              TaskDetailsScreen(task: task),
                                        ),
                                      );
                                    },
                                    child: GlassCard(
                                      child: Row(
                                        children: [
                                          CircleAvatar(
                                            radius: 22,
                                            child: Icon(
                                              task.isDone
                                                  ? Icons.check
                                                  : Icons.schedule,
                                            ),
                                          ),

                                          const SizedBox(width: 14),

                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  task.title,
                                                  style: Theme.of(
                                                    context,
                                                  ).textTheme.titleMedium,
                                                ),

                                                const SizedBox(height: 6),

                                                Text(
                                                  task.description,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          ),

                                          Column(
                                            children: [
                                              Icon(
                                                task.isFavorite
                                                    ? Icons.favorite
                                                    : Icons.favorite_border,
                                                color: Colors.red,
                                              ),

                                              const SizedBox(height: 10),

                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 4,
                                                    ),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  color: task.isDone
                                                      ? Colors.green
                                                      : Colors.orange,
                                                ),
                                                child: Text(
                                                  task.isDone
                                                      ? "Done"
                                                      : "Pending",
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 11,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
