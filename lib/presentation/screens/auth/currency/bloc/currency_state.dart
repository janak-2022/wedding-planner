part of 'currency_cubit.dart';

@freezed
class CurrencyState with _$CurrencyState {
  const factory CurrencyState.initial() = _Initial;

  const factory CurrencyState.loading() = _Loading;

  const factory CurrencyState.success() = _Success;

  const factory CurrencyState.failed() = _Failed;
}
