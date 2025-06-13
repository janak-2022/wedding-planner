part of 'analytics_cubit.dart';

@freezed
class AnalyticsState with _$AnalyticsState {
  const factory AnalyticsState.initial() = _Initial;

  const factory AnalyticsState.loading() = _Loading;

  const factory AnalyticsState.refresh() = _Refresh;

  const factory AnalyticsState.success() = _Success;

  const factory AnalyticsState.failed() = _Failed;
}

extension AnalyticsStateX on AnalyticsState {
  R maybeWhen<R>({
    R Function()? initial,
    R Function()? loading,
    R Function()? refresh,
    R Function()? success,
    R Function()? failed,
    required R Function() orElse,
  }) {
    return switch (this) {
      _Initial() => initial?.call() ?? orElse(),
      _Loading() => loading?.call() ?? orElse(),
      _Refresh() => refresh?.call() ?? orElse(),
      _Success() => success?.call() ?? orElse(),
      _Failed() => failed?.call() ?? orElse(),
      AnalyticsState() => initial?.call() ?? orElse(),
    };
  }
}
