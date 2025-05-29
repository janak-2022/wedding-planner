import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'table_cubit.freezed.dart';

part 'table_state.dart';

class TableCubit extends Cubit<TableState> {
  TableCubit(this._getTablesUC, this._createTableUC, this._updateTableUC)
    : super(const TableState.initial());

  final GetTablesUC _getTablesUC;
  final CreateTableUC _createTableUC;
  final UpdateTableUC _updateTableUC;

  final isLoading = ValueNotifier(false);

  final tables = ValueNotifier<List<DropDown>>([]);

  Future<void> init() async {
    _getTables();
  }

  Future<void> _getTables() async {
    emit(TableState.loading());
    (await _getTablesUC()).fold(
      (error) {
        emit(TableState.failed());
      },
      (response) {
        tables.value = response;
        emit(TableState.success());
      },
    );
  }

  Future<void> onCreateTable(
    BuildContext context, {
    required String name,
    required String capacity,
  }) async {
    isLoading.value = true;

    final params = DropDownParams(name: name, capacity: int.tryParse(capacity));

    (await _createTableUC(params)).fold(
      (error) {
        return isLoading.value = false;
      },
      (response) {
        tables.value = [...tables.value, response.data!];
        isLoading.value = false;
        context.pop(response.data);
      },
    );
  }

  Future<void> onUpdateTable(
    BuildContext context, {
    required String id,
    required String name,
    required String capacity,
  }) async {
    isLoading.value = true;

    final params = DropDownParams(
      id: id,
      name: name,
      capacity: int.tryParse(capacity),
    );

    (await _updateTableUC(params)).fold(
      (error) {
        return isLoading.value = false;
      },
      (response) {
        List<DropDown> items = List<DropDown>.from(tables.value);
        items = items.updateWhere((e) => e.id == id, response.data!);
        tables.value = [...items];
        isLoading.value = false;
        context.pop(response.data);
      },
    );
  }
}
