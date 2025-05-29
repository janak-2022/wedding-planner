import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'event_cubit.freezed.dart';

part 'event_state.dart';

class EventCubit extends Cubit<EventState> {
  EventCubit(this._getEventsUC) : super(const EventState.initial());

  final GetEventsUC _getEventsUC;

  final isLoading = ValueNotifier(false);

  final items = ValueNotifier<List<DropDown>>([]);

  Future<void> init() async {
    _getEvents();
  }

  Future<void> _getEvents() async {
    emit(EventState.loading());
    (await _getEventsUC()).fold(
      (error) {
        emit(EventState.failed());
      },
      (response) {
        items.value = response;
        emit(EventState.success());
      },
    );
  }
}
