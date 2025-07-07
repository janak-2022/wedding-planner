import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'timetables_cubit.freezed.dart';
part 'timetables_state.dart';

class TimetablesCubit extends Cubit<TimetablesState> {
  TimetablesCubit(this._getTimetablesUC)
    : super(const TimetablesState.initial());

  final GetTimetablesUC _getTimetablesUC;
  final events = ValueNotifier<List<TimetableEventData>>([]);
  final params = ValueNotifier(PaginationParams(pagination: true));

  late PagingController<int, Timetable> pagination =
      PagingController<int, Timetable>(
        getNextPageKey: (state) => (state.keys?.last ?? 0) + 1,
        fetchPage: _fetchPage,
      );

  Future<List<Timetable>> _fetchPage(int pageKey) async {
    return (await _getTimetablesUC(params.value.copyWith(page: pageKey))).fold(
      (error) {
        pagination.value = pagination.value.copyWith(
          error: error,
          isLoading: false,
        );
        return <Timetable>[];
      },
      (paginationData) {
        pagination.value = pagination.value.copyWith(
          hasNextPage: !paginationData.isLastPage(),
        );

        return paginationData.docs;
      },
    );
  }

  Future<void> onCreateTimetable(BuildContext context) async {
    final result = await CreateTimetableRoute().push<Timetable>(context);
    if (result != null) {
      pagination.insertIfAbsent(result, (e) => e.id == result.id);
    }
  }

  Future<void> onEventDetails(BuildContext context, {String? id}) async {
    final result = await TimetableDetailsRoute(id: id).push<Timetable>(context);
    if (result != null) {
      if (pagination.items?.any((e) => e.id == result.id) ?? false) {
        if (result.deleted) {
          pagination.deleteIfPresent((e) => e.id == result.id);
        } else {
          pagination.mapItems((item) => item.id == result.id ? result : item);
        }
      } else {
        pagination.insertIfAbsent(result, (e) => e.id == result.id);
      }
    }
  }

  @override
  Future<void> close() {
    events.dispose();
    params.dispose();
    pagination.dispose();
    return super.close();
  }
}
