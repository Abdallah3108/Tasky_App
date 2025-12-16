import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taskyapp2/features/home/home_controller.dart';

import '../../../core/theme/theme_controller.dart';
import '../../../core/utils/app_colors.dart';

class AchievedTasksWidget extends StatelessWidget {
  const AchievedTasksWidget({
    super.key,
    // required this.totalTask,
    // required this.totalDoneTask,
    // required this.percentage,
  });

  // final int totalTask;
  // final int totalDoneTask;
  // final double percentage;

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
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Achieved Tasks',
                    style: Theme.of(context).textTheme.labelMedium!.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '${controller.totalTask - controller.totalDoneTasks} Out of ${controller.totalTask} Done',
                    style: Theme.of(
                      context,
                    ).textTheme.labelMedium!.copyWith(fontSize: 14.sp),
                  ),
                ],
              ),
              Stack(
                alignment: Alignment.center,

                children: [
                  Transform.rotate(
                    angle: -pi / 2,
                    child: SizedBox(
                      width: 48,
                      height: 48,
                      child: CircularProgressIndicator(
                        value: controller.percentage,
                        backgroundColor: Colors.grey,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColors.primary,
                        ),
                        color: AppColors.primary,
                        strokeWidth: 4,
                      ),
                    ),
                  ),
                  Text(
                    "${(controller.percentage * 100).toInt()}%",
                    style: Theme.of(context).textTheme.labelMedium!.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
