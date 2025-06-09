import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'task_cubit.freezed.dart';

part 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit(this._weddingUsersUC) : super(const TaskState.initial());

  final WeddingUsersUC _weddingUsersUC;

  final isLoading = ValueNotifier(false);

  final items = ValueNotifier<List<DropDown>>([]);

  Future<void> init() async {
    _getTasks();
  }

  Future<void> _getTasks() async {
    emit(TaskState.loading());
    (await _weddingUsersUC("")).fold(
      (error) {
        emit(TaskState.failed());
      },
      (response) {
        items.value.clear();
        items.value.addAll(
          response.map((element) {
            return DropDown(
              id: element.id,
              name: element.name,
              capacity: 0,
              allocated: 0,
            );
          }),
        );
        emit(TaskState.success());
      },
    );
  }
}
