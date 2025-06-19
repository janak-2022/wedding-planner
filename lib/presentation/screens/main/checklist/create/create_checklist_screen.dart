import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:share_plus/share_plus.dart';

class CreateChecklistScreen extends StatefulWidget {
  const CreateChecklistScreen({super.key});

  @override
  State<CreateChecklistScreen> createState() => _CreateChecklistScreenState();
}

class _CreateChecklistScreenState extends State<CreateChecklistScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CreateChecklistCubit>().init(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateChecklistCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.checklist,
      builder: (context, snapshot, child) {
        return ScaffoldWidget(
          appBar: AppBarWidget(
            title: snapshot != null ? context.strings.editTask : context.strings.addTask,
            onBack: () => context.pop(snapshot),
          ),
          body: child ?? SizedBox.shrink(),
        );
      },
      child: BlocBuilder<CreateChecklistCubit, CreateChecklistState>(
        buildWhen: (_, state) => state.maybeWhen(submit: () => false, orElse: () => true),
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            orElse: () => SingleChildScrollView(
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
                        if (value.isLocalFile) {
                          final items = [...cubit.attachments.value];
                          cubit.attachments.value = items..removeAt(index);
                        } else {
                          cubit.onDeleteAttachment(context, value);
                        }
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
        },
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
        return context.validator.validateEmptyField(value, context.strings.erTitleEmpty);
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
          suffixIcon: Icon(Icons.chevron_right_rounded),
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
    final segments = [
      SegmentData(title: context.strings.todo),
      SegmentData(title: context.strings.inProgress),
      SegmentData(title: context.strings.done),
    ];

    return ValueListenableBuilder(
      valueListenable: task,
      builder: (context, snapshot, _) {
        return SegmentButtonsWidget(
          selected: snapshot?.when(
            toDo: () => segments[0],
            inProgress: () => segments[1],
            done: () => segments[2],
          ),
          segments: segments,
          validator: (value) =>
              context.validator.validateEmptyField(value, context.strings.erTaskStatusEmpty),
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
          enablePastDates: true,
          validator: (value) =>
              context.validator.validateEmptyField(value, context.strings.erTaskDueDateEmpty),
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
    final segments = [
      SegmentData(title: context.strings.low),
      SegmentData(title: context.strings.medium),
      SegmentData(title: context.strings.high, icon: AppIcons.icFlag),
    ];

    return ValueListenableBuilder(
      valueListenable: priority,
      builder: (context, snapshot, _) {
        return SegmentButtonsWidget(
          selected: snapshot?.when(
            low: () => segments[0],
            medium: () => segments[1],
            high: () => segments[2],
          ),
          segments: segments,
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

  Future<void> _onSendInvitation(BuildContext context, String name, String inviteCode) async {
    if (inviteCode.isNotEmpty) {
      final result = await ShareHelper().shareInvitation(context, name, inviteCode);
      if (result.status == ShareResultStatus.success) {
        context.strings.inviteSent.showToast();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ProfileBuilderWidget(
      builder: (context, data) {
        return AssignTaskWidget(
          task: assignTask,
          onInvite: () => _onSendInvitation(context, data.name, data.wedding?.inviteCode ?? ''),
        );
      },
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
              onPressed: () => cubit.onCreateChecklist(context),
            ),
            ...cubit.checklist.value != null
                ? [
                    SizedBox(height: 16),
                    TextButton.icon(
                      label: Text(context.strings.deleteCheckList),
                      icon: SvgPicture.asset(
                        AppIcons.icDelete,
                        width: 18,
                        height: 18,
                        colorFilter: ColorFilter.mode(AppColors.cRed, BlendMode.srcIn),
                      ),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.cRed,
                        textStyle: context.textStyles.textStyle16.copyWith(
                          fontWeight: FontWeight.w500,
                          height: 1.5,
                        ),
                        iconColor: AppColors.cRed,
                      ),
                      onPressed: () => cubit.onDeleteChecklist(context),
                    ),
                  ]
                : [],
          ],
        );
      },
    );
  }
}
