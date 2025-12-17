import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:taskyapp2/models/task_model.dart';

import '../../../core/constants/storage_key.dart';
import '../../../core/services/preferences_manager.dart';

class TasksController extends ChangeNotifier {
  List<TaskModel> tasks = [];
  List<TaskModel> todoTasks = [];
  List<TaskModel> completeTasks = [];
  List<TaskModel> highPriorityTasks = [];

  init() {
    loadTasks();
  }

  void loadTasks() async {
    final finalTask = PreferencesManager().getString(StorageKey.tasks);
    if (finalTask != null) {
      final decoded = jsonDecode(finalTask);

      List<dynamic> taskAfterDecode = [];

      if (decoded is List) {
        taskAfterDecode = decoded;
      } else if (decoded is Map) {
        taskAfterDecode = [decoded];
      }

      tasks = taskAfterDecode.map((e) => TaskModel.fromJson(e)).toList();
      todoTasks = tasks.where((element) => element.isDone == false).toList();
      completeTasks = tasks.where((element) => element.isDone == true).toList();
      highPriorityTasks =
          tasks.where((element) => element.isHighPriority).toList();
      highPriorityTasks = highPriorityTasks.reversed.toList();

      // calculatePercentage();
    }
    notifyListeners();
  }

  void doneTodoTask(bool? value, int? index) async {
    todoTasks[index!].isDone = value ?? false;

    final allData = PreferencesManager().getString(StorageKey.tasks);
    if (allData != null) {
      final int newIndex = tasks.indexWhere((e) => e.id == todoTasks[index].id);
      tasks[newIndex] = todoTasks[index];

      await PreferencesManager().setString(StorageKey.tasks, jsonEncode(tasks));
      loadTasks();
    }
    notifyListeners();
  }

  void doneCompleteTask(bool? value, int? index) async {
    completeTasks[index!].isDone = value ?? false;

    final allData = PreferencesManager().getString(StorageKey.tasks);
    if (allData != null) {
      final int newIndex = tasks.indexWhere(
        (e) => e.id == completeTasks[index].id,
      );
      tasks[newIndex] = completeTasks[index];

      await PreferencesManager().setString(StorageKey.tasks, jsonEncode(tasks));
      loadTasks();
    }
    notifyListeners();
  }

  void doneHighPriorityTask(bool? value, int? index) async {
    highPriorityTasks[index!].isDone = value ?? false;

    final allData = PreferencesManager().getString(StorageKey.tasks);
    if (allData != null) {
      final int newIndex = tasks.indexWhere(
        (e) => e.id == highPriorityTasks[index].id,
      );
      tasks[newIndex] = highPriorityTasks[index];

      await PreferencesManager().setString(StorageKey.tasks, jsonEncode(tasks));
      loadTasks();
    }
    notifyListeners();
  }

  void deleteTodoTask(int? id) async {
    if (id == null) return;

    tasks.removeWhere((e) => e.id == id);

    todoTasks.removeWhere((task) => task.id == id);

    final updatedTask = tasks.map((e) => e.toJson()).toList();
    PreferencesManager().setString(StorageKey.tasks, jsonEncode(updatedTask));
    notifyListeners();
  }

  void deleteCompleteTask(int? id) async {
    if (id == null) return;

    tasks.removeWhere((e) => e.id == id);

    completeTasks.removeWhere((task) => task.id == id);

    final updatedTask = tasks.map((e) => e.toJson()).toList();
    PreferencesManager().setString(StorageKey.tasks, jsonEncode(updatedTask));
    notifyListeners();
  }

  void deleteHighPriorityTask(int? id) async {
    if (id == null) return;

    tasks.removeWhere((e) => e.id == id);

    highPriorityTasks.removeWhere((task) => task.id == id);

    final updatedTask = tasks.map((e) => e.toJson()).toList();
    PreferencesManager().setString(StorageKey.tasks, jsonEncode(updatedTask));
    notifyListeners();
  }
}
