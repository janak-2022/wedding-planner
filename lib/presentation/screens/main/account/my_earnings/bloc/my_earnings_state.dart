part of 'my_earnings_cubit.dart';

@freezed
class MyEarningsState with _$MyEarningsState {
  const factory MyEarningsState.initial() = _Initial;

  const factory MyEarningsState.loading() = _Loading;

  const factory MyEarningsState.refresh() = _Refresh;

  const factory MyEarningsState.success() = _Success;

  const factory MyEarningsState.failed(String message) = _Failed;
}
