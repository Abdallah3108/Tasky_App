import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taskyapp2/core/shared_components/task_item_widget.dart';
import 'package:taskyapp2/features/home/home_controller.dart';

class SliverTaskListWidget extends StatelessWidget {
  const SliverTaskListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeController>(
      builder: (
        BuildContext context,
        HomeController controller,
        Widget? child,
      ) {
        return controller.tasks.isEmpty
            ? SliverToBoxAdapter(
              child: Center(
                child: Text(
                  'No Tasks Found',
                  style: Theme.of(
                    context,
                  ).textTheme.labelMedium!.copyWith(fontSize: 20.sp),
                ),
              ),
            )
            : SliverPadding(
              padding: EdgeInsets.only(bottom: 50).r,
              sliver: SliverList.builder(
                itemCount: controller.tasks.length,
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8).r,
                    child: TaskItemWidget(
                      model: controller.tasks[index],

                      onChanged:
                          (bool? value) => controller.doneTask(value, index),
                      onDelete: (int id) => controller.deleteTask(id),
                      onEdit: () => controller.loadTasks(),
                    ),
                  );
                },
              ),
            );
      },
    );
  }
}
