import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'event_details_cubit.freezed.dart';
part 'event_details_state.dart';

class EventDetailsCubit extends Cubit<EventDetailsState> {
  EventDetailsCubit(this._getTimetableUC) : super(const EventDetailsState.initial());

  final GetTimetableUC _getTimetableUC;

  void init(BuildContext context) {
    final id = context.getQueryParam(pkId);
    _getTimetable(id);
  }

  Future<void> _getTimetable(String id) async {
    emit(EventDetailsState.loading());

    (await _getTimetableUC(id)).fold(
      (error) {
        emit(EventDetailsState.failed(error.message));
      },
      (response) {
        if (response.data != null) {
          emit(EventDetailsState.success(response.data!));
        } else {
          emit(EventDetailsState.failed(response.message));
        }
      },
    );
  }

  Future<void> onEventDetails(BuildContext context, Timetable data) async {
    final result = await CreateTimetableRoute($extra: data).push<Timetable>(context);
    emit(EventDetailsState.success(result ?? data));
  }
}
