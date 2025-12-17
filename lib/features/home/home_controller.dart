import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:taskyapp2/models/task_model.dart';

import '../../core/constants/storage_key.dart';
import '../../core/services/preferences_manager.dart';

class HomeController with ChangeNotifier {
  HomeController() {
    init();
  }

  List<TaskModel> tasksList = [];
  String? username;
  String? userImagePath;
  List<TaskModel> tasks = [];
  bool isDone = false;
  int totalTask = 0;
  int totalDoneTasks = 0;
  double percentage = 0;

  init() {
    loadUserData();
    loadTasks();
  }

  void loadUserData() async {
    username = PreferencesManager().getString(StorageKey.username);
    userImagePath = PreferencesManager().getString(StorageKey.userImage);

    notifyListeners();
  }

  void loadTasks() async {
    final finalTask = PreferencesManager().getString('tasks');
    if (finalTask != null) {
      final decoded = jsonDecode(finalTask);

      List<dynamic> taskAfterDecode = [];

      if (decoded is List) {
        taskAfterDecode = decoded;
      } else if (decoded is Map) {
        taskAfterDecode = [decoded];
      }

      tasks = taskAfterDecode.map((e) => TaskModel.fromJson(e)).toList();
      calculatePercentage();
    }
    notifyListeners();
  }

  calculatePercentage() {
    totalTask = tasks.length;
    totalDoneTasks = tasks.where((element) => element.isDone).length;
    percentage = totalTask == 0 ? 0 : totalDoneTasks / totalTask;
    notifyListeners();
  }

  doneTask(bool? value, int? index) async {
    tasks[index!].isDone = value ?? false;
    calculatePercentage();

    final updatedTask = tasks.map((e) => e.toJson()).toList();
    PreferencesManager().setString(StorageKey.tasks, jsonEncode(updatedTask));
    notifyListeners();
  }

  deleteTask(int? id) async {
    if (id == null) return;

    tasks.removeWhere((task) => task.id == id);
    calculatePercentage();

    final updatedTask = tasks.map((e) => e.toJson()).toList();
    PreferencesManager().setString(StorageKey.tasks, jsonEncode(updatedTask));
    notifyListeners();
  }
}
