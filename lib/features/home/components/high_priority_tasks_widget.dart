import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taskyapp2/core/constants/storage_key.dart';
import 'package:taskyapp2/core/services/preferences_manager.dart';
import 'package:taskyapp2/core/widgets/custom_svg_picture.dart';
import 'package:taskyapp2/features/home/home_controller.dart';

import '../../../core/theme/theme_controller.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/widgets/custom_check_box.dart';
import '../../tasks/high_priorty_tasks_view.dart';

class HighPriorityTasksWidget extends StatelessWidget {
  const HighPriorityTasksWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (
        BuildContext context,
        HomeController controller,
        Widget? child,
      ) {
        return Container(
          width: double.infinity,

          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color:
                  ThemeController.isLight()
                      ? Color(0xffe5ede9)
                      : Colors.transparent,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'High Priority Tasks',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.primary,
                      ),
                    ),
                    // SizedBox(height: 8.h),
                    ...controller.tasks
                        .where((e) => e.isHighPriority)
                        .take(4)
                        .map((element) {
                          return Row(
                            children: [
                              CustomCheckBox(
                                value: element.isDone,
                                onChanged: (bool? value) async {
                                  final index = controller.tasks.indexWhere(
                                    (e) => e.id == element.id,
                                  );
                                  controller.doneTask(value, index);

                                  final updatedTask =
                                      controller.tasks
                                          .map((e) => e.toJson())
                                          .toList();
                                  await PreferencesManager().setString(
                                    StorageKey.tasks,
                                    jsonEncode(updatedTask),
                                  );
                                },
                              ),
                              Expanded(
                                child: Text(
                                  element.taskName,
                                  style:
                                      element.isDone
                                          ? Theme.of(
                                            context,
                                          ).textTheme.titleLarge!.copyWith(
                                            fontWeight: FontWeight.w600,
                                          )
                                          : Theme.of(
                                            context,
                                          ).textTheme.titleMedium!.copyWith(
                                            fontWeight: FontWeight.w600,
                                          ),

                                  maxLines: 1,
                                ),
                              ),
                            ],
                          );
                        }),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (BuildContext context) {
                        return HighPriorityTasksView();
                      },
                    ),
                  );
                  controller.loadTasks();
                },
                child: Container(
                  width: 56.w,
                  height: 56.h,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey, width: 1),
                  ),
                  child: CustomSvgPicture(
                    path: 'assets/arrowupright.svg',
                    withColorFilter: true,
                    width: 24.w,
                    height: 24.h,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
