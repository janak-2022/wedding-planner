import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/domain/index.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'dropdown_state.dart';
part 'dropdown_cubit.freezed.dart';

class DropDownCubit extends Cubit<DropDownState> {
  DropDownCubit(this._getTablesUseCase) : super(const DropDownState.initial());

  final GetTablesUseCase _getTablesUseCase;

  final tables = ValueNotifier<List<Dropdown>>([]);


  Future<void> init() async {
    await _getTables();
  }

  Future<void> _getTables() async {
    emit(DropDownState.loading());
    (await _getTablesUseCase()).fold(
      (error) => emit(DropDownState.failed()),
      (response) {
        tables.value = response;
        emit(DropDownState.success());
      },
    );
  }
}
