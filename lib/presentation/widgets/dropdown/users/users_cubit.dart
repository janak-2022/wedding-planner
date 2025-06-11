import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'users_cubit.freezed.dart';
part 'users_state.dart';

class UsersCubit extends Cubit<UsersState> {
  UsersCubit(this._weddingUsersUC) : super(const UsersState.initial());

  final WeddingUsersUC _weddingUsersUC;

  final isLoading = ValueNotifier(false);

  final items = ValueNotifier<List<DropDown>>([]);

  Future<void> init() async {
    _getUsers();
  }

  Future<void> _getUsers() async {
    emit(UsersState.loading());
    (await _weddingUsersUC()).fold(
      (error) {
        emit(UsersState.failed());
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
        emit(UsersState.success());
      },
    );
  }
}
