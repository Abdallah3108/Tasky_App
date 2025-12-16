import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:taskyapp2/models/task_model.dart';

import '../../core/constants/storage_key.dart';
import '../../core/services/preferences_manager.dart';

class TasksController extends ChangeNotifier {
  List<TaskModel> tasks = [];
  List<TaskModel> todoTasks = [];
  List<TaskModel> completedTasks = [];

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
      // calculatePercentage();
    }
    notifyListeners();
  }

  void doneTask(bool? value, int? index) async {
    todoTasks[index!].isDone = value ?? false;

    final allData = PreferencesManager().getString(StorageKey.tasks);
    if (allData != null) {
      // List<TaskModel> allDataList =
      //     (jsonDecode(allData) as List)
      //         .map((e) => TaskModel.fromJson(e))
      //         .toList();
      final int newIndex = tasks.indexWhere((e) => e.id == todoTasks[index].id);
      tasks[newIndex] = todoTasks[index];

      await PreferencesManager().setString(StorageKey.tasks, jsonEncode(tasks));
      loadTasks();
    }
  }

  void deleteTask(int? id) async {
    if (id == null) return;

    tasks.removeWhere((e) => e.id == id);

    // setState(() {
    todoTasks.removeWhere((task) => task.id == id);
    // });
    final updatedTask = tasks.map((e) => e.toJson()).toList();
    PreferencesManager().setString(StorageKey.tasks, jsonEncode(updatedTask));
    notifyListeners();
  }
}
