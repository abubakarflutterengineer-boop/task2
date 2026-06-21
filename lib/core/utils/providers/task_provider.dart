import 'package:flutter/material.dart';
import '../../../models/task_model.dart';
import '../../../service/task_api_service.dart';

enum TaskFilter { all, today, completed, pending, favorite }

class TaskProvider extends ChangeNotifier {
  final TaskApiService _api = TaskApiService();

  List<TaskModel> _tasks = [];
  TaskFilter _filter = TaskFilter.all;

  bool _isLoading = false;
  String? _error;

  List<TaskModel> get tasks => _tasks;
  TaskFilter get filter => _filter;
  bool get isLoading => _isLoading;
  String? get error => _error;

  List<TaskModel> get filteredTasks {
    final now = DateTime.now();

    switch (_filter) {
      case TaskFilter.completed:
        return _tasks.where((t) => t.isDone).toList();

      case TaskFilter.pending:
        return _tasks.where((t) => !t.isDone).toList();

      case TaskFilter.favorite:
        return _tasks.where((t) => t.isFavorite).toList();

      case TaskFilter.today:
        return _tasks.where((t) {
          return t.createdAt.year == now.year &&
              t.createdAt.month == now.month &&
              t.createdAt.day == now.day;
        }).toList();

      case TaskFilter.all:
        return _tasks;
    }
  }
  Future<void> fetchTasks() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _tasks = await _api.getTasks();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<void> createTask(TaskModel task) async {
    try {
      _tasks.insert(0, task); // optimistic UI
      notifyListeners();

      final created = await _api.createTask(task);
      _tasks[0] = created;

      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();

      // rollback on failure
      _tasks.removeAt(0);
    }
  }
  Future<void> updateTask(TaskModel task) async {
    try {
      final index = _tasks.indexWhere((t) => t.id == task.id);
      if (index == -1) return;

      _tasks[index] = task;
      notifyListeners();

      await _api.updateTask(task);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> deleteTask(String id) async {
    try {
      final index = _tasks.indexWhere((t) => t.id == id);
      if (index == -1) return;
      _tasks.removeAt(index);
      notifyListeners();

      await _api.deleteTask(id);
    } catch (e) {
      _error = e.toString();
      notifyListeners();

      // rollback if fail
      await fetchTasks();
    }
  }
  Future<void> toggleDone(TaskModel task) async {
    final updated = task.copyWith(isDone: !task.isDone);
    await updateTask(updated);
  }
  Future<void> toggleFavorite(TaskModel task) async {
    final updated = task.copyWith(isFavorite: !task.isFavorite);
    await updateTask(updated);
  }

  void setFilter(TaskFilter f) {
    _filter = f;
    notifyListeners();
  }

  void clearTasks() {
    _tasks = [];
    notifyListeners();
  }
}
