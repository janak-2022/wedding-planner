import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'guest_analytics_cubit.freezed.dart';

part 'guest_analytics_state.dart';

class GuestAnalyticsCubit extends Cubit<GuestAnalyticsState> {
  GuestAnalyticsCubit(this._getGuestAnalyticsUC)
    : super(const GuestAnalyticsState.initial());

  final GetGuestAnalyticsUC _getGuestAnalyticsUC;

  void init() {
    _getAnalytics();
  }

  Future<void> _getAnalytics() async {
    emit(GuestAnalyticsState.loading());
    (await _getGuestAnalyticsUC()).fold(
      (error) => emit(GuestAnalyticsState.failed()),
      (response) => emit(GuestAnalyticsState.success(response.data!)),
    );
  }
}
