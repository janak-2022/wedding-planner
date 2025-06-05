part of 'guest_analytics_cubit.dart';

@freezed
class GuestAnalyticsState with _$GuestAnalyticsState {
  const factory GuestAnalyticsState.initial() = _Initial;

  const factory GuestAnalyticsState.loading() = _Loading;

  const factory GuestAnalyticsState.success(GuestAnalytics data) = _Success;

  const factory GuestAnalyticsState.failed() = _Failed;
}

extension GuestAnalyticsStateX on GuestAnalyticsState {
  R maybeWhen<R>({
    R Function()? initial,
    R Function()? loading,
    R Function(GuestAnalytics data)? success,
    R Function()? failed,
    required R Function() orElse,
  }) {
    return switch (this) {
      _Initial() => initial?.call() ?? orElse(),
      _Loading() => loading?.call() ?? orElse(),
      _Success(:final data) => success?.call(data) ?? orElse(),
      _Failed() => failed?.call() ?? orElse(),
      GuestAnalyticsState() => initial?.call() ?? orElse(),
    };
  }
}
