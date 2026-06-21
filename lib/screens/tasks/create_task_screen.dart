import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskmaster/widgets/buttons/glass_button.dart';

import '../../core/utils/providers/task_provider.dart';
import '../../models/task_model.dart';
import '../../widgets/app_widgets/animated_back_ground.dart';
import '../../widgets/app_widgets/custom_app_snackbar.dart';
import '../../widgets/text_fields/glass_text_field.dart';
import '../../core/utils/app_sizes/app_spacing.dart';
import '../../widgets/buttons/custom_text_button.dart';
import '../../widgets/app_widgets/app_glass_container.dart';
import '../../widgets/onboarding_widgets/glass_icon.dart';
import '../../widgets/auth_widgets/auth_header.dart';

class CreateTaskScreen extends StatefulWidget {
  const CreateTaskScreen({super.key});

  @override
  State<CreateTaskScreen> createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends State<CreateTaskScreen> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();

  DateTime? selectedDate;

  bool isFavorite = false;
  bool isLoading = false;

  @override
  void dispose() {
    titleController.dispose();
    descController.dispose();
    super.dispose();
  }

  Future<void> pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      setState(() => selectedDate = date);
    }
  }

  Future<void> createTask() async {
    if (titleController.text.trim().isEmpty) return;

    setState(() => isLoading = true);

    final task = TaskModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: titleController.text.trim(),
      isDone: false,
      isFavorite: isFavorite,
      createdAt: selectedDate ?? DateTime.now(),
    );

    try {
      final provider = context.read<TaskProvider>();
      await provider.createTask(task);

      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      CustomAppSnackBar.show(context, "Faild to create Task");
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: AnimatedBackground()),
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  AuthHeader(
                    title: "Create Task",
                    subtitle:
                        "Create And manage your daily tasks by Task Master",
                  ),
                  AppSpacing.h28,
                  AppGlassContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        GlassIcon(icon: Icons.task_rounded),
                        AppSpacing.h48,
                        GlassTextField(
                          hintText: "Task Title",
                          prefixIcon: Icons.title_outlined,
                          controller: titleController,
                        ),
                        AppSpacing.h16,
                        GlassTextField(
                          hintText: "Description",
                          maxLines: 4,
                          controller: descController,
                        ),
                        AppSpacing.h16,
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                selectedDate == null
                                    ? "No date selected"
                                    : selectedDate!.toString().split(" ")[0],
                              ),
                            ),
                            CustomTextButton(
                              onPressed: pickDate,
                              text: Text("Pick Date"),
                            ),
                          ],
                        ),
                        AppSpacing.h12,
                        SwitchListTile(
                          value: isFavorite,
                          onChanged: (v) => setState(() => isFavorite = v),
                          title: const Text("Mark as Favorite"),
                        ),
                        AppSpacing.h32,
                        AppGlassButton(
                          text: "Create Task",
                          onPressed: createTask,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
