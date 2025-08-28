import 'package:bloc/bloc.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_checklist_cubit.freezed.dart';
part 'create_checklist_state.dart';

class CreateChecklistCubit extends Cubit<CreateChecklistState> {
  CreateChecklistCubit(
    this._getChecklistUC,
    this._createChecklistUC,
    this._updateChecklistUC,
    this._deleteChecklistUC,
    this._deleteAttachmentUC,
  ) : super(const CreateChecklistState.initial());

  final GetChecklistUC _getChecklistUC;
  final CreateChecklistUC _createChecklistUC;
  final UpdateChecklistUC _updateChecklistUC;
  final DeleteChecklistUC _deleteChecklistUC;
  final DeleteAttachmentUC _deleteAttachmentUC;

  final formKey = GlobalKey<FormState>();

  final checklist = ValueNotifier<Checklist?>(null);

  final taskTitle = TextEditingController();
  final dueDate = ValueNotifier<DateTime?>(null);
  final category = ValueNotifier<Category?>(null);
  final assignTask = ValueNotifier<DropDown?>(null);
  final notes = TextEditingController();
  final status = ValueNotifier<TaskStatus>(TaskStatus.toDo);
  final priority = ValueNotifier<TaskPriority?>(null);
  final tags = ValueNotifier<List<DropDown>>([]);
  final attachments = ValueNotifier<List<String>>([]);
  final subtasks = ValueNotifier<List<Subtask>>([]);

  void init(BuildContext context) {
    final id = context.getQueryParam(pId);
    if (id.isNotEmpty) {
      checklist.value = Checklist(id: id);
      _getChecklistDetails(id);
    }
  }

  Future<void> onSelectCategory(BuildContext context) async {
    final result = await CategoriesRoute(
      $extra: category.value,
    ).push<Category?>(context);
    if (result != null) {
      category.value = result;
    }
  }

  Future<void> _getChecklistDetails(String id) async {
    emit(const CreateChecklistState.loading());
    (await _getChecklistUC(id)).fold(
      (error) {
        error.message.showSnackBar();
        emit(const CreateChecklistState.failed());
      },
      (response) {
        checklist.value = response.data;

        taskTitle.text = response.data?.title ?? '';
        dueDate.value = response.data?.dueDate;
        category.value = response.data?.category;
        notes.text = response.data?.note ?? '';
        status.value = response.data?.status ?? TaskStatus.toDo;
        priority.value = response.data?.priority;
        attachments.value = response.data?.attachments ?? [];
        tags.value = response.data?.tag ?? [];
        subtasks.value = response.data?.subtask ?? [];

        if (response.data?.assign != null) {
          assignTask.value = DropDown(
            id: response.data?.assign?.id ?? '',
            name: response.data?.assign?.name ?? '',
          );
        }

        emit(const CreateChecklistState.success());
      },
    );
  }

  ChecklistParams _getCheckListParams() {
    final tagList = tags.value.map((e) => e.id).toList();

    final attachments = this.attachments.value
        .where((e) => e.isLocalFile)
        .map((e) => e)
        .toList();

    return ChecklistParams(
      title: taskTitle.text.trim(),
      status: status.value,
      category: category.value?.id,
      priority: priority.value,
      assign: assignTask.value?.id,
      dueDate: dueDate.value,
      note: notes.text.trim(),
      attachments: attachments.isNotEmpty ? attachments : null,
      tag: tagList.isNotEmpty ? tagList : null,
      subtask: subtasks.value.isNotEmpty ? subtasks.value : null,
    );
  }

  Future<void> onCreateChecklist(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      if (checklist.value?.id.isNotEmpty ?? false) {
        emit(const CreateChecklistState.submit());

        final params = _getCheckListParams().copyWith(id: checklist.value?.id);

        (await _updateChecklistUC(params)).fold(
          (error) => {
            emit(CreateChecklistState.failed()),
            error.message.showSnackBar(),
          },
          (response) {
            emit(CreateChecklistState.success());
            context.pop(response.data);
          },
        );
      } else {
        emit(const CreateChecklistState.submit());

        (await _createChecklistUC(_getCheckListParams())).fold(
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

  Future<void> onDeleteChecklist(BuildContext context) async {
    final result = await showDeleteConfirmationDialog(
      context,
      message: context.strings.deleteTaskMessage,
    );
    if (result == true) {
      LoadingDialog(context).show();
      (await _deleteChecklistUC(checklist.value?.id ?? '')).fold(
        (error) => LoadingDialog(context).hide(),
        (response) {
          LoadingDialog(context).hide();
          context.pop(checklist.value);
        },
      );
    }
  }

  Future<void> onDeleteAttachment(BuildContext context, String value) async {
    LoadingDialog(context).show();

    (await _deleteAttachmentUC(value)).fold(
      (error) => LoadingDialog(context).hide(),
      (response) {
        LoadingDialog(context).hide();
        final item = attachments.value.firstWhereOrNull((e) => e == value);
        if (item != null && item == value) {
          attachments.value = [...attachments.value]..remove(item);
        }
      },
    );
  }
}
