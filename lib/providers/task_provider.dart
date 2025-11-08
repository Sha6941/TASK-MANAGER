import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/task_model1.dart';
import '../storage/hive.dart';


class TaskProvider with ChangeNotifier {
  List<TaskModel> _tasks = [];

  List<TaskModel> get tasks => _tasks;

  void loadTasks() {
    final box = Boxes.getTasks();
    _tasks = box.values.toList();
    notifyListeners();
  }

  void addTask(TaskModel task) {
    final box = Boxes.getTasks();
    box.add(task);
    loadTasks();
  }

  void updateTask(TaskModel task) {
    task.save();
    loadTasks();
  }

  void deleteTask(TaskModel task) {
    task.delete();
    loadTasks();
  }

  int get completedTasks => _tasks.where((t) => t.isCompleted).length;
  int get pendingTasks => _tasks.where((t) => !t.isCompleted).length;
}
