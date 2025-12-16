import 'dart:convert';

import 'package:flutter/material.dart';

import '../../core/constants/storage_key.dart';
import '../../core/services/preferences_manager.dart';
import '../../models/task_model.dart';
import '../navigation/main_screen.dart';

class AddTaskController extends ChangeNotifier {
  final TextEditingController taskNameController = TextEditingController();
  final TextEditingController taskDescriptionController =
      TextEditingController();
  bool isHighPriority = true;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  addTask(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      // save data at {SharedPrefrence}
      final taskJson = PreferencesManager().getString(StorageKey.tasks);
      List<dynamic> listTasks = []; //--> List<Map<String,dynamic>>
      if (taskJson != null) {
        listTasks = jsonDecode(taskJson);
      }

      TaskModel model = TaskModel(
        id: listTasks.length + 1,
        taskName: taskNameController.text,
        taskDescription: taskDescriptionController.text,
        isHighPriority: isHighPriority,
      );

      listTasks.add(model.toJson());

      final taskEncode = jsonEncode(listTasks);
      await PreferencesManager().setString(StorageKey.tasks, taskEncode);

      // pref.setString('tasks', jsonEncode(listTasks));

      final finalTask = PreferencesManager().getString(StorageKey.tasks);
      final taskAfterDecode = jsonDecode(finalTask ?? "[]") as List<dynamic>;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (BuildContext context) {
            return MainScreen();
          },
        ),
      );
    }
  }

  void toggle(bool value) {
    isHighPriority = value;
    notifyListeners();
  }
}
