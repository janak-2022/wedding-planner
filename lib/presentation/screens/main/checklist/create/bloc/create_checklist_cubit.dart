import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/core/index.dart';
import 'package:perfect_wedding_planner/data/index.dart';
import 'package:perfect_wedding_planner/data/models/enum/task_priority.dart';
import 'package:perfect_wedding_planner/domain/index.dart';

part 'create_checklist_cubit.freezed.dart';

part 'create_checklist_state.dart';

class CreateChecklistCubit extends Cubit<CreateChecklistState> {
  CreateChecklistCubit(this._createChecklistUC)
    : super(const CreateChecklistState.initial());

  final CreateChecklistUC _createChecklistUC;

  final formKey = GlobalKey<FormState>();

  final taskTitle = TextEditingController();
  final dueDate = ValueNotifier<DateTime?>(null);
  final category = ValueNotifier<Category?>(null);
  final assignTask = ValueNotifier<DropDown?>(null);
  final notes = TextEditingController();
  final status = ValueNotifier<TaskStatus>(TaskStatus.toDo);
  final priority = ValueNotifier<TaskPriority>(TaskPriority.low);
  final tags = ValueNotifier<List<DropDown>>([]);
  final attachments = ValueNotifier<List<String>>([]);

  Future<void> onSelectCategory(BuildContext context) async {
    final result = await CategoriesRoute().push<Category?>(context);
    if (result != null) {
      category.value = result;
    }
  }

  Future<void> onCreateChecklist(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      emit(const CreateChecklistState.submit());

      final tagList = tags.value.map((e) => e.id).toList();

      final attachments = this.attachments.value
          .where((e) => e.isLocalFile)
          .map((e) => e)
          .toList();

      final param = ChecklistParams(
        title: taskTitle.text,
        status: status.value,
        category: category.value?.id,
        priority: priority.value,
        assign: assignTask.value?.id,
        dueDate: dueDate.value,
        note: notes.text,
        attachments: attachments.isNotEmpty ? attachments : null,
        tag: tagList.isNotEmpty ? tagList : null,
      );

      (await _createChecklistUC(param)).fold(
        (error) => {
          emit(CreateChecklistState.failed()),
          error.message.showSnackBar(),
        },
        (response) {
          emit(CreateChecklistState.success());
          context.pop(response.data);
        },
      );
    }
  }
}
