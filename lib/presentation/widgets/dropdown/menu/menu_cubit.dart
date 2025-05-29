import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'menu_cubit.freezed.dart';

part 'menu_state.dart';

class MenuCubit extends Cubit<MenuState> {
  MenuCubit(this._getMenusUC) : super(const MenuState.initial());

  final GetMenusUC _getMenusUC;

  final isLoading = ValueNotifier(false);

  final items = ValueNotifier<List<DropDown>>([]);

  Future<void> init() async {
    _getMenus();
  }

  Future<void> _getMenus() async {
    emit(MenuState.loading());
    (await _getMenusUC()).fold(
      (error) {
        emit(MenuState.failed());
      },
      (response) {
        items.value = response;
        emit(MenuState.success());
      },
    );
  }
}
