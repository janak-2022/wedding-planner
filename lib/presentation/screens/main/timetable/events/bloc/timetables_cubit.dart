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

  Future<void> init() async {
    // emit(const TimetablesState.loading());
    //
    // final result = await _getTimetablesUC(params);
    //
    // result.fold(
    //   (failure) {
    //     emit(TimetablesState.failed(failure.message));
    //   },
    //   (timetables) {
    //     events.value = timetables
    //         .map((timetable) => _convertToEventData(timetable))
    //         .toList();
    //     emit(const TimetablesState.success());
    //   },
    // );
  }

  Future<List<Timetable>> _fetchPage(int pageKey) async {
    final result = await _getTimetablesUC(params.value.copyWith(page: pageKey));

    return result.fold(
      (error) {
        pagination.value = pagination.value.copyWith(
          error: error,
          isLoading: false,
        );
        return <Timetable>[];
      },
      (response) {
        events.value = [];

        // pagination.value = pagination.value.copyWith(
        //   hasNextPage: !response.isLastPage(),
        // );

        return response.docs;
      },
    );
  }

  TimetableEventData _convertToEventData(Timetable timetable) {
    return TimetableEventData(
      id: timetable.id,
      title: timetable.name,
      description: timetable.note.isNotEmpty
          ? timetable.note
          : 'No description available',
      imageUrl: timetable.image.isNotEmpty
          ? timetable.image
          : 'https://images.unsplash.com/photo-1519741497674-611481863552?w=400',
    );
  }

  void onCreateTimetable(BuildContext context) {
    CreateTimetableRoute().push<dynamic>(context);
  }

  void onEventDetails(BuildContext context, {String? id}) {
    EventDetailsRoute(id: id).push<void>(context);
  }

  @override
  Future<void> close() {
    events.dispose();
    return super.close();
  }
}
