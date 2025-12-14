import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taskyapp2/core/widgets/custom_svg_picture.dart';
import 'package:taskyapp2/features/home/components/sliver_task_list_widget.dart';
import 'package:taskyapp2/features/home/home_controller.dart';

import '../../core/utils/app_colors.dart';
import '../add_task/add_task_view.dart';
import 'components/achieved_tasks_widget.dart';
import 'components/high_priority_tasks_widget.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<HomeController>(
      create: (BuildContext context) => HomeController(),
      child: Consumer<HomeController>(
        builder: (BuildContext context, value, Widget? child) {
          final HomeController controller = context.read<HomeController>();
          return Scaffold(
            floatingActionButton: SizedBox(
              width: 167.w,
              height: 40.h,
              child: FloatingActionButton.extended(
                backgroundColor: AppColors.primary,
                label: Text('Add New Task'),
                icon: Icon(Icons.add, color: AppColors.textColorAtDark),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (BuildContext context) {
                        return AddTaskView();
                      },
                    ),
                  );
                },
              ),
            ),
            body: SafeArea(
              child: Padding(
                padding: EdgeInsets.all(16).r,
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundImage:
                                    value.userImagePath == null
                                        ? AssetImage('assets/person.png')
                                        : FileImage(File(value.userImagePath!)),
                              ),
                              SizedBox(width: 8.w),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Good Evening ,${value.username} ',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium!
                                        .copyWith(fontWeight: FontWeight.w500),
                                  ),
                                  Text(
                                    'One task at a time.One step closer.',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelMedium!.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            'Yuhuu ,Your work Is',
                            style: Theme.of(context).textTheme.displayMedium!,
                          ),
                          Row(
                            children: [
                              Text(
                                'almost done ! ',
                                style:
                                    Theme.of(context).textTheme.displayMedium!,
                              ),
                              CustomSvgPicture(
                                path: 'assets/hand.svg',
                                withColorFilter: false,
                              ),
                            ],
                          ),
                          SizedBox(height: 16.h),
                          AchievedTasksWidget(
                            totalTask: value.totalTask,
                            totalDoneTask: value.totalDoneTasks,
                            percentage: value.percentage,
                          ),
                          SizedBox(height: 8.h),
                          HighPriorityTasksWidget(
                            refresh: () {
                              controller.loadTasks();
                            },
                            tasks: value.tasks,
                            onTap: (bool? isChecked, int? index) async {
                              value.tasks[index!].isDone = isChecked ?? false;
                              controller.calculatePercentage();
                            },
                          ),
                          SizedBox(height: 20.h),
                          Text(
                            'My Tasks',
                            style: Theme.of(
                              context,
                            ).textTheme.labelMedium!.copyWith(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(height: 16.h),
                        ],
                      ),
                    ),
                    SliverTaskListWidget(
                      emptyMessage: 'No Tasks Found',
                      tasks: value.tasks,
                      onTap: (bool? value, int? index) async {
                        controller.doneTask(value, index);
                      },
                      onDelete: (int? id) {
                        controller.deleteTask(id);
                      },
                      onEdit: () {
                        controller.loadTasks();
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
