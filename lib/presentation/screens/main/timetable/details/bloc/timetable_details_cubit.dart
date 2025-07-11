import 'package:add_2_calendar/add_2_calendar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'timetable_details_cubit.freezed.dart';
part 'timetable_details_state.dart';

class TimetableDetailsCubit extends Cubit<TimetableDetailsState> {
  TimetableDetailsCubit(this._getTimetableUC, this._deleteTimetableUC)
    : super(const TimetableDetailsState.initial());

  final GetTimetableUC _getTimetableUC;
  final DeleteTimelineUC _deleteTimetableUC;

  void init(BuildContext context) {
    final id = context.getQueryParam(pkId);
    _getTimetable(id);
  }

  Future<void> _getTimetable(String id) async {
    emit(TimetableDetailsState.loading());

    (await _getTimetableUC(id)).fold(
      (error) => emit(TimetableDetailsState.failed(error.message)),
      (response) {
        if (response.data != null) {
          emit(TimetableDetailsState.success(response.data!));
        } else {
          emit(TimetableDetailsState.failed(response.message));
        }
      },
    );
  }

  Future<void> onEventDetails(BuildContext context, Timetable data) async {
    final result = await CreateTimetableRoute(
      $extra: data,
    ).push<Timetable>(context);

    emit(TimetableDetailsState.success(result ?? data));
  }

  Future<void> onDeleteEvent(BuildContext context, Timetable data) async {
    final result = await showDeleteConfirmationDialog(
      context,
      message: context.strings.deleteEventMessage,
    );

    if (result == true) {
      LoadingDialog(context).show();
      (await _deleteTimetableUC(data.id)).fold(
        (error) => LoadingDialog(context).hide(),
        (response) {
          LoadingDialog(context).hide();
          context.pop(data.copyWith(deleted: true));
        },
      );
    }
  }

  Future<void> onExportEventToCalendar(
    BuildContext context, {
    required Timetable data,
  }) async {
    final event = Event(
      title: data.name,
      description: '${data.note}\n\nCover image: ${data.cover}',
      startDate: data.date?.at(data.startTime) ?? DateTime.now(),
      endDate: data.date?.at(data.endTime) ?? DateTime.now(),
    );

    await Add2Calendar.addEvent2Cal(event);
  }
}
