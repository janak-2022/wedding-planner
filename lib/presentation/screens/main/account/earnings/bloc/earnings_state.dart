part of 'earnings_cubit.dart';

@freezed
class EarningsState with _$EarningsState {
  const factory EarningsState.initial() = _Initial;

  const factory EarningsState.loading() = _Loading;

  const factory EarningsState.refresh() = _Refresh;

  const factory EarningsState.success() = _Success;

  const factory EarningsState.failed(String message) = _Failed;
}
