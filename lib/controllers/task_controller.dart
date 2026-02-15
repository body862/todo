import 'package:flutter/foundation.dart';
import '../models/task_model.dart';
class TaskController extends ChangeNotifier {
  final List<Task> _tasks = [];
  // Getters
  List<Task> get allTasks => _tasks;
  List<Task> get pendingTasks =>
      _tasks.where((task) => !task.isCompleted).toList();
  List<Task> get completedTasks =>
      _tasks.where((task) => task.isCompleted).toList();
  int get pendingCount => pendingTasks.length;
  int get completedCount => completedTasks.length;
  int get totalCount => _tasks.length;
  // Add a new task
  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners();
  }
  // Delete a task
  void deleteTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
    notifyListeners();
  }
  // Toggle task completion
  void toggleTaskCompletion(String id) {
    final taskIndex = _tasks.indexWhere((task) => task.id == id);
    if (taskIndex != -1) {
      _tasks[taskIndex].toggleComplete();
      notifyListeners();
    }
  }
  // Update a task
  void updateTask(String id, Task updatedTask) {
    final taskIndex = _tasks.indexWhere((task) => task.id == id);
    if (taskIndex != -1) {
      _tasks[taskIndex] = updatedTask;
      notifyListeners();
    }
  }
  // Clear completed tasks
  void clearCompletedTasks() {
    _tasks.removeWhere((task) => task.isCompleted);
    notifyListeners();
  }
  // Clear all tasks
  void clearAllTasks() {
    _tasks.clear();
    notifyListeners();
  }
}