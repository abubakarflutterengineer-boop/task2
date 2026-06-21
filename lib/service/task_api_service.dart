import '../models/task_model.dart';

class TaskApiService {
  final List<TaskModel> _db = [
    TaskModel(
      id: "1",
      title: "Complete Flutter UI",
      description: "Finish dashboard UI",
      isDone: false,
      isFavorite: true,
      createdAt: DateTime.now(),
    ),
    TaskModel(
      id: "2",
      title: "Fix API integration",
      description: "Connect provider with backend",
      isDone: true,
      isFavorite: false,
      createdAt: DateTime.now(),
    ),
    TaskModel(
      id: "3",
      title: "Write documentation",
      description: "Add project docs",
      isDone: false,
      isFavorite: false,
      createdAt: DateTime.now(),
    ),
  ];

  Future<List<TaskModel>> getTasks() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return List.from(_db);
  }

  Future<TaskModel> createTask(TaskModel task) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final newTask = TaskModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: task.title,
      description: task.description,
      isDone: task.isDone,
      isFavorite: task.isFavorite,
      createdAt: task.createdAt,
      dueDate: task.dueDate,
      priority: task.priority,
    );

    _db.insert(0, newTask);
    return newTask;
  }
  Future<TaskModel> updateTask(TaskModel task) async {
    await Future.delayed(const Duration(milliseconds: 400));

    final index = _db.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      _db[index] = task;
    }

    return task;
  }

  Future<void> deleteTask(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));

    _db.removeWhere((t) => t.id == id);
  }
}
