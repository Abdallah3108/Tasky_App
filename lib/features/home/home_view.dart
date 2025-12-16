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
    // final HomeController controller = context.read<HomeController>();
    return ChangeNotifierProvider<HomeController>(
      create: (BuildContext context) => HomeController(),
      child: Scaffold(
        floatingActionButton: SizedBox(
          width: 167.w,
          height: 40.h,
          child: Builder(
            builder: (BuildContext context) {
              return FloatingActionButton.extended(
                backgroundColor: AppColors.primary,
                label: Text('Add New Task'),
                icon: Icon(Icons.add, color: AppColors.textColorAtDark),
                onPressed: () async {
                  final bool? result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (BuildContext context) {
                        return AddTaskView();
                      },
                    ),
                  );
                  if (result != null && result) {
                    context.read<HomeController>().loadTasks();
                  }
                },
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
                          Selector<HomeController, String?>(
                            selector:
                                (context, HomeController controller) =>
                                    controller.userImagePath,
                            builder: (
                              BuildContext context,
                              String? userImagePath,
                              Widget? child,
                            ) {
                              return CircleAvatar(
                                backgroundImage:
                                    userImagePath == null
                                        ? AssetImage('assets/person.png')
                                        : FileImage(File(userImagePath)),
                              );
                            },
                          ),
                          SizedBox(width: 8.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Selector<HomeController, String?>(
                                selector:
                                    (context, HomeController controller) =>
                                        controller.username,
                                builder: (
                                  BuildContext context,
                                  String? username,
                                  Widget? child,
                                ) {
                                  return Text(
                                    'Good Evening ,$username ',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium!
                                        .copyWith(fontWeight: FontWeight.w500),
                                  );
                                },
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
                            style: Theme.of(context).textTheme.displayMedium!,
                          ),
                          CustomSvgPicture(
                            path: 'assets/hand.svg',
                            withColorFilter: false,
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      AchievedTasksWidget(),
                      SizedBox(height: 8.h),
                      HighPriorityTasksWidget(),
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

                SliverTaskListWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
