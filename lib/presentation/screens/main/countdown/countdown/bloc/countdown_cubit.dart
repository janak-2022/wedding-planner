import 'package:add_2_calendar/add_2_calendar.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'countdown_cubit.freezed.dart';
part 'countdown_state.dart';

class CountdownCubit extends Cubit<CountdownState> {
  CountdownCubit(this._getCountdownsUC) : super(const CountdownState.initial());

  final GetCountdownsUC _getCountdownsUC;

  List<GlobalKey> getKeys(List<Countdown> items) {
    return items.map((e) => GlobalKey()).toList();
  }

  void init(BuildContext context) => _getCountdowns();

  Future<void> refresh() async => await _getCountdowns(refresh: true);

  Future<void> _getCountdowns({bool refresh = false}) async {
    emit(refresh ? CountdownState.refresh() : CountdownState.loading());

    final params = PaginationParams(pagination: false, page: 1);

    (await _getCountdownsUC(params)).fold(
      (error) => emit(CountdownState.failed(error.message)),
      (response) {
        emit(CountdownState.success(response, getKeys(response)));
      },
    );
  }

  Future<void> onCreateCountdown(BuildContext context, Countdown? item) async {
    CreateCountdownRoute($extra: item).push<Countdown>(context).then((result) {
      if (result != null) {
        final countdowns = [...state.items];
        final index = countdowns.indexWhere((e) => e.id == result.id);

        if (index != -1) {
          if (result.deleted) {
            countdowns.removeAt(index);
            emit(CountdownState.success(countdowns, getKeys(countdowns)));
          } else {
            final items = countdowns.updateAt(index, result);
            emit(CountdownState.success(items, getKeys(items)));
          }
        } else {
          final keys = getKeys([result, ...countdowns]);
          emit(CountdownState.success([result, ...countdowns], keys));
        }
      }
    });
  }

  Future<void> onSaveToCalendar(BuildContext context, Countdown data) async {
    final event = Event(
      title: data.title,
      startDate: data.safeDate,
      endDate: data.safeDate,
      allDay: true,
    );

    await Add2Calendar.addEvent2Cal(event);
  }
}
