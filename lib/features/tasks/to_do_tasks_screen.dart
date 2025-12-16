import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taskyapp2/features/tasks/tasks_controller.dart';

import '../../core/shared_components/task_list_widget.dart';

class ToDoTasksScreen extends StatelessWidget {
  const ToDoTasksScreen({super.key});

  // void _loadTasks() {
  //   final finalTask = PreferencesManager().getString(StorageKey.tasks);
  //   if (finalTask != null) {
  //     final decoded = jsonDecode(finalTask);
  //
  //     List<dynamic> taskAfterDecode = [];
  //
  //     if (decoded is List) {
  //       taskAfterDecode = decoded;
  //     } else if (decoded is Map) {
  //       taskAfterDecode = [decoded];
  //     }
  //
  //     setState(() {
  //       todoTasks = taskAfterDecode.map((e) => TaskModel.fromJson(e)).toList();
  //       todoTasks =
  //           todoTasks.where((element) => element.isDone == false).toList();
  //     });
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TasksController>(
      create: (_) => TasksController()..init(),
      builder: (context, _) {
        final controller = context.read<TasksController>();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Text(
                'To Do Tasks',
                style: Theme.of(
                  context,
                ).textTheme.displaySmall!.copyWith(fontSize: 20.sp),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Consumer<TasksController>(
                  builder: (BuildContext context, value, Widget? child) {
                    return TaskListWidget(
                      emptyMessage: 'To Do Tasks Is Empty',
                      tasks: value.todoTasks,
                      onTap: (value, index) async {
                        controller.doneTask(value, index);
                      },
                      onDelete: (int? id) {
                        // _deleteTask(id);
                        controller.deleteTask(id);
                      },

                      onEdit: () {
                        controller.loadTasks();
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
