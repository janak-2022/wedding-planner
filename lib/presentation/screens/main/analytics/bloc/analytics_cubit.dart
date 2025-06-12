import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'analytics_cubit.freezed.dart';

part 'analytics_state.dart';

class AnalyticsCubit extends Cubit<AnalyticsState> {
  AnalyticsCubit(this._getGuestAnalyticsUC)
    : super(const AnalyticsState.initial());

  final GetGuestAnalyticsUC _getGuestAnalyticsUC;

  final guestsAnalytics = ValueNotifier<GuestAnalytics?>(null);

  void initGuestAnalytics() {
    _getGuestAnalytics();
  }

  void initChecklistAnalytics() {
    _getChecklistAnalytics();
  }

  Future<void> _getGuestAnalytics() async {
    emit(AnalyticsState.loading());
    (await _getGuestAnalyticsUC()).fold(
      (error) => emit(AnalyticsState.failed()),
      (response) {
        guestsAnalytics.value = response.data;
        emit(AnalyticsState.success());
      },
    );
  }

  Future<void> _getChecklistAnalytics() async {}
}
