import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'menu_cubit.freezed.dart';

part 'menu_state.dart';

class MenuCubit extends Cubit<MenuState> {
  MenuCubit(this._getMenusUC, this._createMenuUC, this._updateMenuUC)
    : super(const MenuState.initial());

  final GetMenusUC _getMenusUC;
  final CreateMenuUC _createMenuUC;
  final UpdateMenuUC _updateMenuUC;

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

  Future<void> onCreateMenu(
    BuildContext context, {
    required String name,
  }) async {
    isLoading.value = true;

    final params = DropDownParams(name: name);

    (await _createMenuUC(params)).fold(
      (error) {
        return isLoading.value = false;
      },
      (response) {
        items.value = [response.data!, ...items.value];
        isLoading.value = false;
        context.pop(response.data);
      },
    );
  }

  Future<void> onUpdateMenu(
    BuildContext context, {
    required String id,
    required String name,
  }) async {
    isLoading.value = true;

    final params = DropDownParams(id: id, name: name);

    (await _updateMenuUC(params)).fold(
      (error) {
        return isLoading.value = false;
      },
      (response) {
        List<DropDown> items = List<DropDown>.from(this.items.value);
        this.items.value = items.updateWhere((e) => e.id == id, response.data!);
        isLoading.value = false;
        context.pop(response.data);
      },
    );
  }
}
