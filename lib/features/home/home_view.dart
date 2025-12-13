import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskyapp2/core/services/preferences_manager.dart';
import 'package:taskyapp2/core/widgets/custom_svg_picture.dart';
import 'package:taskyapp2/features/home/components/sliver_task_list_widget.dart';

import '../../core/constants/storage_key.dart';
import '../../core/utils/app_colors.dart';
import '../../models/task_model.dart';
import '../add_task/add_task_view.dart';
import 'components/achieved_tasks_widget.dart';
import 'components/high_priority_tasks_widget.dart';

class HomeView extends StatefulWidget {
  HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  String? username;
  String? userImagePath;
  List<TaskModel> tasks = [];
  bool isDone = false;
  int totalTask = 0;
  int doneTask = 0;
  double percentage = 0;

  @override
  void initState() {
    super.initState();
    _loadUserName();
    _loadTasks();
  }

  void _loadUserName() async {
    setState(() {
      username = PreferencesManager().getString(StorageKey.username);
      userImagePath = PreferencesManager().getString('user_image');
    });
  }

  void _loadTasks() async {
    final finalTask = PreferencesManager().getString('tasks');
    if (finalTask != null) {
      final decoded = jsonDecode(finalTask);

      List<dynamic> taskAfterDecode = [];

      if (decoded is List) {
        taskAfterDecode = decoded;
      } else if (decoded is Map) {
        taskAfterDecode = [decoded];
      }

      setState(() {
        tasks = taskAfterDecode.map((e) => TaskModel.fromJson(e)).toList();
        _calculatePercentage();
      });
    }
  }

  _calculatePercentage() {
    totalTask = tasks.length;
    doneTask = tasks.where((element) => element.isDone).length;
    percentage = totalTask == 0 ? 0 : doneTask / totalTask;
  }

  _doneTask(bool? value, int? index) async {
    setState(() {
      tasks[index!].isDone = value ?? false;
      _calculatePercentage();
    });

    final updatedTask = tasks.map((e) => e.toJson()).toList();
    PreferencesManager().setString('tasks', jsonEncode(updatedTask));
  }

  _deleteTask(int? id) async {
    if (id == null) return;
    setState(() {
      tasks.removeWhere((task) => task.id == id);
      _calculatePercentage();
    });
    final updatedTask = tasks.map((e) => e.toJson()).toList();
    PreferencesManager().setString('tasks', jsonEncode(updatedTask));
  }

  @override
  Widget build(BuildContext context) {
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
                              userImagePath == null
                                  ? AssetImage('assets/person.png')
                                  : FileImage(File(userImagePath!)),
                        ),
                        SizedBox(width: 8.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Good Evening ,${username} ',
                              style: Theme.of(context).textTheme.labelMedium!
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
                          style: Theme.of(context).textTheme.displayMedium!,
                        ),
                        CustomSvgPicture(
                          path: 'assets/hand.svg',
                          withColorFilter: false,
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    AchievedTasksWidget(
                      totalTask: totalTask,
                      doneTask: doneTask,
                      percentage: percentage,
                    ),
                    SizedBox(height: 8.h),
                    HighPriorityTasksWidget(
                      refresh: () {
                        _loadTasks();
                      },
                      tasks: tasks,
                      onTap: (bool? value, int? index) async {
                        setState(() {
                          tasks[index!].isDone = value ?? false;
                          _calculatePercentage();
                        });
                      },
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      'My Tasks',
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 16.h),
                  ],
                ),
              ),
              SliverTaskListWidget(
                emptyMessage: 'No Tasks',
                tasks: tasks,
                onTap: (bool? value, int? index) async {
                  _doneTask(value, index);
                },
                onDelete: (int? id) {
                  _deleteTask(id);
                },
                onEdit: () {
                  _loadTasks();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
