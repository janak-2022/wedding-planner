import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/data/models/enum/priority_group.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreateChecklistScreen extends StatelessWidget {
  const CreateChecklistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateChecklistCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(
        title: context.strings.addChecklist,
        onBack: () => context.pop(),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        child: Column(
          children: [
            _CheckListTaskTitleWidget(),
            SizedBox(height: 10),
            _CheckListCategoryWidget(),
            SizedBox(height: 10),
            _GuestTaskTabsWidget(task: cubit.task),
            SizedBox(height: 10),
            _CheckListDueDateWidget(),
            SizedBox(height: 10),
            _CheckListPriorityWidget(priority: cubit.priority),
            SizedBox(height: 10),
            _ChecklistAssignTaskWidget(),
            SizedBox(height: 10),
            _CheckListNotesWidget(),
            SizedBox(height: 10),
            _CheckListAddAttachmentWidget(),
            SizedBox(height: 10),
            TagsWidget(
              borderColor: AppColors.greenPrimary,
              foregroundColor: AppColors.cTextGreen,
              tags: cubit.tags,
            ),
            SizedBox(height: 32),
            _CheckListButtonContainerWidget(),
          ],
        ),
      ),
    );
  }
}

class _CheckListTaskTitleWidget extends StatelessWidget {
  const _CheckListTaskTitleWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateChecklistCubit>();

    return InputTextWidget(
      controller: cubit.taskTitle,
      hintText: context.strings.taskTitle,
      prefixIcon: SvgPicture.asset(AppIcons.icTaskTitle),
      textInputAction: TextInputAction.next,
    );
  }
}

class _CheckListCategoryWidget extends StatelessWidget {
  const _CheckListCategoryWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateChecklistCubit>();

    return InputTextWidget(
      controller: cubit.category,
      hintText: context.strings.category,
      prefixIcon: SvgPicture.asset(AppIcons.icCategory),
      suffixIcon: Icon(Icons.chevron_right),
      textInputAction: TextInputAction.next,
      onTap: () {},
    );
  }
}

class _GuestTaskTabsWidget extends StatelessWidget {
  const _GuestTaskTabsWidget({required this.task});

  final ValueNotifier<TaskGroup?> task;

  @override
  Widget build(BuildContext context) {
    final tabs = [
      context.strings.todo,
      context.strings.inProgress,
      context.strings.done,
    ];

    return ValueListenableBuilder(
      valueListenable: task,
      builder: (context, snapshot, _) {
        return CheckListTabsWidget(
          selected: snapshot?.when(
            toDo: () => context.strings.todo,
            inProgress: () => context.strings.inProgress,
            done: () => context.strings.done,
          ),
          tabs: tabs,
          validator: (value) => context.validator.validateEmptyField(
            value,
            context.strings.erTaskStatusEmpty,
          ),
          onTabSelected: (value, index) {
            task.value = TaskGroup.values[index];
          },
        );
      },
    );
  }
}

class _CheckListDueDateWidget extends StatelessWidget {
  const _CheckListDueDateWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateChecklistCubit>();

    return InputTextWidget(
      controller: cubit.dueDate,
      hintText: context.strings.dueDate,
      prefixIcon: SvgPicture.asset(AppIcons.icCalendar),
      textInputAction: TextInputAction.next,
    );
  }
}

class _CheckListPriorityWidget extends StatelessWidget {
  const _CheckListPriorityWidget({required this.priority});

  final ValueNotifier<PriorityGroup?> priority;

  @override
  Widget build(BuildContext context) {
    final tabs = [
      context.strings.low,
      context.strings.medium,
      context.strings.high,
    ];

    return ValueListenableBuilder(
      valueListenable: priority,
      builder: (context, snapshot, _) {
        return CheckListTabsWidget(
          selected: snapshot?.when(
            low: () => context.strings.low,
            medium: () => context.strings.medium,
            high: () => context.strings.high,
          ),
          tabs: tabs,
          validator: (value) => context.validator.validateEmptyField(
            value,
            context.strings.erPriorityEmpty,
          ),
          onTabSelected: (value, index) {
            priority.value = PriorityGroup.values[index];
          },
        );
      },
    );
  }
}

class _ChecklistAssignTaskWidget extends StatelessWidget {
  const _ChecklistAssignTaskWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateChecklistCubit>();

    return InputTextWidget(
      controller: cubit.assignTask,
      hintText: context.strings.assignTask,
      prefixIcon: SvgPicture.asset(AppIcons.icAssignTask),
      textInputAction: TextInputAction.next,
    );
  }
}

class _CheckListNotesWidget extends StatelessWidget {
  const _CheckListNotesWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateChecklistCubit>();

    return InputTextWidget(
      controller: cubit.notes,
      hintText: context.strings.notes,
      prefixIcon: SvgPicture.asset(AppIcons.icNote),
      textInputAction: TextInputAction.next,
    );
  }
}

class _CheckListAddAttachmentWidget extends StatelessWidget {
  const _CheckListAddAttachmentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return DashButtonWidget(
      autoResize: false,
      prefixIcon: Icon(Icons.add_circle_outline),
      text: context.strings.addAttachment,
      onPressed: () {},
    );
  }
}

class _CheckListButtonContainerWidget extends StatelessWidget {
  const _CheckListButtonContainerWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateChecklistCubit>();

    return BlocBuilder<CreateChecklistCubit, CreateChecklistState>(
      builder: (context, state) {
        return Column(
          children: [
            ButtonWidget.elevated(
              text: context.strings.add,
              autoResize: false,
              // state: state.maybeWhen(
              //   submit: () => ButtonState.loading,
              //   orElse: () => ButtonState.enable,
              // ),
              onPressed: () => {},
            ),
          ],
        );
      },
    );
  }
}
