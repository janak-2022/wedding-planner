import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'event_cubit.freezed.dart';

part 'event_state.dart';

class EventCubit extends Cubit<EventState> {
  EventCubit(this._getEventsUC, this._createEventUC, this._updateEventUC)
    : super(const EventState.initial());

  final GetEventsUC _getEventsUC;
  final CreateEventUC _createEventUC;
  final UpdateEventUC _updateEventUC;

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

  Future<void> onCreateEvent(
    BuildContext context, {
    required String name,
  }) async {
    isLoading.value = true;

    final params = DropDownParams(name: name);

    (await _createEventUC(params)).fold(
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

  Future<void> onUpdateEvent(
    BuildContext context, {
    required String id,
    required String name,
  }) async {
    isLoading.value = true;

    final params = DropDownParams(id: id, name: name);

    (await _updateEventUC(params)).fold(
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
