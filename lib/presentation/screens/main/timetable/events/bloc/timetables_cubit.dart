import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'timetables_cubit.freezed.dart';
part 'timetables_state.dart';

class TimetablesCubit extends Cubit<TimetablesState> {
  TimetablesCubit(this._getTimetablesUC, this._getTemplatesUC)
    : super(const TimetablesState.initial());

  final GetTimetablesUC _getTimetablesUC;
  final GetTimetableTemplatesUC _getTemplatesUC;

  void init(BuildContext context) => _getTimetables();

  Future<void> refresh() async => await _getTimetables(refresh: true);

  Future<void> _getTimetables({bool refresh = false}) async {
    emit(refresh ? TimetablesState.refresh() : TimetablesState.loading());

    final params = PaginationParams(pagination: false, page: 1);

    (await _getTimetablesUC(params)).fold(
      (error) => emit(TimetablesState.failed(error.message)),
      (response) => _getTemplates(response),
    );
  }

  Future<void> _getTemplates(List<Timetable> items) async {
    final params = PaginationParams(pagination: false, page: 1);

    (await _getTemplatesUC(params)).fold(
      (error) => emit(TimetablesState.failed(error.message)),
      (response) => emit(TimetablesState.success(items, response)),
    );
  }

  Future<void> onCreateTimetable(BuildContext context, Timetable? item) async {
    CreateTimetableRoute($extra: item).push<Timetable>(context).then((result) {
      if (result != null) {
        final items = [result, ...state.items];
        emit(TimetablesState.success(items, state.templates));
      }
    });
  }

  Future<void> onEventDetails(BuildContext context, {String? id}) async {
    final result = await TimetableDetailsRoute(id: id).push<Timetable>(context);
    if (result != null) {
      if (state.items.any((e) => e.id == result.id)) {
        if (result.deleted) {
          final items = [...state.items]..removeWhere((e) => e.id == result.id);
          emit(TimetablesState.success(items, state.templates));
        } else {
          final items = [...state.items];
          items.updateWhere((e) => e.id == result.id, result);
          emit(TimetablesState.success([...items], state.templates));
        }
      } else {
        final items = [result, ...state.items];
        emit(TimetablesState.success(items, state.templates));
      }
    }
  }
}
