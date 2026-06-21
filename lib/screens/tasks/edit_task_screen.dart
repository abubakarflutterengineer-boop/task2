import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/task_model.dart';
import '../../core/utils/providers/task_provider.dart';
import '../../widgets/app_widgets/animated_back_ground.dart';

class EditTaskScreen extends StatefulWidget {
  final TaskModel task;

  const EditTaskScreen({super.key, required this.task});

  @override
  State<EditTaskScreen> createState() => _EditTaskScreenState();
}

class _EditTaskScreenState extends State<EditTaskScreen> {
  late TextEditingController titleController;
  late TextEditingController descriptionController;

  late DateTime dueDate;
  late bool isFavorite;
  late bool isDone;

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(text: widget.task.title);

    descriptionController = TextEditingController(
      text: widget.task.description,
    );

    isFavorite = widget.task.isFavorite;
    isDone = widget.task.isDone;
  }

  Future<void> pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: dueDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      setState(() {
        dueDate = date;
      });
    }
  }

  Future<void> saveTask() async {
    final updatedTask = widget.task.copyWith(
      title: titleController.text.trim(),
      description: descriptionController.text.trim(),
      dueDate: dueDate,
      isFavorite: isFavorite,
      isDone: isDone,
    );

    await context.read<TaskProvider>().updateTask(updatedTask);

    if (!mounted) return;

    Navigator.pop(context);
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: AnimatedBackground()),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    "Edit Task",
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),

                  const SizedBox(height: 25),

                  TextField(
                    controller: titleController,
                    decoration: const InputDecoration(hintText: "Task Title"),
                  ),

                  const SizedBox(height: 15),

                  TextField(
                    controller: descriptionController,
                    maxLines: 4,
                    decoration: const InputDecoration(hintText: "Description"),
                  ),

                  const SizedBox(height: 20),

                  ListTile(
                    title: Text(dueDate.toString().split(" ").first),
                    trailing: const Icon(Icons.calendar_month),
                    onTap: pickDate,
                  ),

                  SwitchListTile(
                    value: isFavorite,
                    title: const Text("Favorite"),
                    onChanged: (v) {
                      setState(() => isFavorite = v);
                    },
                  ),

                  SwitchListTile(
                    value: isDone,
                    title: const Text("Completed"),
                    onChanged: (v) {
                      setState(() => isDone = v);
                    },
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: saveTask,
                      child: const Text("Save Changes"),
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
