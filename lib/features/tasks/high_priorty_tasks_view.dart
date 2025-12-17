import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taskyapp2/features/tasks/controllers/tasks_controller.dart';

import '../../core/shared_components/task_list_widget.dart';

class HighPriorityTasksView extends StatelessWidget {
  const HighPriorityTasksView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TasksController>(
      create: (_) => TasksController()..init(),
      builder: (context, _) {
        final controller = context.read<TasksController>();
        return Scaffold(
          appBar: AppBar(
            title: Text(
              'High Priority Tasks',
              style: Theme.of(
                context,
              ).textTheme.labelMedium!.copyWith(fontSize: 20.sp),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Consumer<TasksController>(
              builder: (BuildContext context, value, Widget? child) {
                return TaskListWidget(
                  emptyMessage: 'High Priority Tasks Is Empty',
                  tasks: value.highPriorityTasks,
                  onTap: (bool? value, int? index) async {
                    controller.doneHighPriorityTask(value, index);
                  },
                  onDelete: (int? id) {
                    controller.deleteHighPriorityTask(id);
                  },
                  onEdit: () {
                    controller.loadTasks();
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }
}
