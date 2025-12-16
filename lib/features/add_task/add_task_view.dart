import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:taskyapp2/features/add_task/add_task_controller.dart';

import '../../core/utils/app_colors.dart';
import '../../core/widgets/custom_elevated_button.dart';
import '../../core/widgets/custom_text_form_field.dart';

class AddTaskView extends StatelessWidget {
  const AddTaskView({super.key});

  @override
  Widget build(BuildContext _) {
    return ChangeNotifierProvider<AddTaskController>(
      create: (BuildContext context) => AddTaskController(),
      builder: (context, _) {
        final controller = context.read<AddTaskController>();
        return Scaffold(
          appBar: AppBar(title: Text('New Task')),
          body: Padding(
            padding: const EdgeInsets.all(16).r,
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Task Name',
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                          SizedBox(height: 8.h),
                          CustomTextFormField(
                            controller: controller.taskNameController,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please Enter Your Task Name';
                              }
                              return null;
                            },
                            hintText: 'Finish UI design for login screen',
                          ),
                          SizedBox(height: 20.h),
                          Text(
                            'Task Description',
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                          SizedBox(height: 8.h),
                          CustomTextFormField(
                            controller: controller.taskDescriptionController,

                            height: 160.h,
                            hintText:
                                'Finish onboarding UI and hand off to devs by Thursday.',
                          ),
                          SizedBox(height: 20.h),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "High Priority",
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                              const Spacer(),
                              SizedBox(
                                width: 52.sp,
                                height: 32.sp,
                                child: Consumer<AddTaskController>(
                                  builder: (
                                    BuildContext context,
                                    value,
                                    Widget? child,
                                  ) {
                                    return Switch(
                                      value: value.isHighPriority,
                                      onChanged: (bool value) {
                                        controller.toggle(value);
                                      },
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  CustomElevatedButton(
                    text: 'Add Task',
                    icon: Icon(Icons.add, color: AppColors.textColorAtDark),
                    onPressed: () async {
                      context.read<AddTaskController>().addTask(context);
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
