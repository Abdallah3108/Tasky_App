import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taskyapp2/features/tasks/controllers/tasks_controller.dart';

import '../../core/shared_components/task_list_widget.dart';

class CompletedTasksView extends StatelessWidget {
  const CompletedTasksView({super.key});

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
                'Completed Tasks',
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
                      emptyMessage: 'No Tasks Completed',
                      tasks: value.completeTasks,
                      onTap: (bool? value, int? index) async {
                        controller.doneCompleteTask(value, index);
                      },
                      onDelete: (int? id) {
                        controller.deleteCompleteTask(id);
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
