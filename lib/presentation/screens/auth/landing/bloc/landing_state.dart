part of 'landing_cubit.dart';

@freezed
class LandingState with _$LandingState {
  const factory LandingState.initial() = _Initial;

  const factory LandingState.loading() = _Loading;

  const factory LandingState.success() = _Success;

  const factory LandingState.failed() = _Failed;
}