import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/data/models/enum/task_priority.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreateChecklistScreen extends StatelessWidget {
  const CreateChecklistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateChecklistCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(
        title: context.strings.addTask,
        onBack: () => context.pop(),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        child: Form(
          key: cubit.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _CheckListTaskTitleWidget(),
              SizedBox(height: 10),
              _CheckListCategoryWidget(),
              SizedBox(height: 10),
              _GuestTaskTabsWidget(task: cubit.status),
              SizedBox(height: 10),
              _CheckListDueDateWidget(),
              SizedBox(height: 10),
              _CheckListPriorityWidget(priority: cubit.priority),
              SizedBox(height: 10),
              _ChecklistAssignTaskWidget(assignTask: cubit.assignTask),
              SizedBox(height: 10),
              _CheckListNotesWidget(),
              SizedBox(height: 10),
              AttachmentWidget(
                attachments: cubit.attachments,
                foregroundColor: Theme.of(context).primaryColorDark,
                onDelete: (String value, int index) {
                  final items = [...cubit.attachments.value];
                  cubit.attachments.value = items..removeAt(index);
                },
              ),
              SizedBox(height: 10),
              TagsWidget(tags: cubit.tags),
              SizedBox(height: 32),
              _ButtonContainerWidget(),
            ],
          ),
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
      validator: (value) {
        return context.validator.validateEmptyField(
          value,
          context.strings.erTitleEmpty,
        );
      },
    );
  }
}

class _CheckListCategoryWidget extends StatelessWidget {
  const _CheckListCategoryWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateChecklistCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.category,
      builder: (context, snapshot, _) {
        return InputTextWidget(
          controller: TextEditingController(text: snapshot?.name ?? ''),
          hintText: context.strings.category,
          prefixIcon: SvgPicture.asset(AppIcons.icCategory),
          suffixIcon: Icon(Icons.chevron_right),
          textInputAction: TextInputAction.next,
          onTap: () => cubit.onSelectCategory(context),
        );
      },
    );
  }
}

class _GuestTaskTabsWidget extends StatelessWidget {
  const _GuestTaskTabsWidget({required this.task});

  final ValueNotifier<TaskStatus?> task;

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
            task.value = TaskStatus.values[index];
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

    return ValueListenableBuilder(
      valueListenable: cubit.dueDate,
      builder: (context, snapshot, _) {
        return DatePickerWidget(
          hintText: context.strings.dueDate,
          selected: snapshot,
          validator: (value) => context.validator.validateEmptyField(
            value,
            context.strings.erTaskDueDateEmpty,
          ),
          onDateChange: (value) => cubit.dueDate.value = value,
        );
      },
    );
  }
}

class _CheckListPriorityWidget extends StatelessWidget {
  const _CheckListPriorityWidget({required this.priority});

  final ValueNotifier<TaskPriority?> priority;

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
          onTabSelected: (value, index) {
            priority.value = TaskPriority.values[index];
          },
        );
      },
    );
  }
}

class _ChecklistAssignTaskWidget extends StatelessWidget {
  _ChecklistAssignTaskWidget({required this.assignTask});

  final ValueNotifier<DropDown?> assignTask;

  @override
  Widget build(BuildContext context) {
    return AssignTaskWidget(task: assignTask);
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

class _ButtonContainerWidget extends StatelessWidget {
  const _ButtonContainerWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateChecklistCubit>();

    return BlocBuilder<CreateChecklistCubit, CreateChecklistState>(
      builder: (context, state) {
        return Column(
          children: [
            ButtonWidget.elevated(
              text: context.strings.save,
              autoResize: false,
              state: state.maybeWhen(
                submit: () => ButtonState.loading,
                orElse: () => ButtonState.enable,
              ),
              onPressed: () => {cubit.onCreateChecklist(context)},
            ),
          ],
        );
      },
    );
  }
}
