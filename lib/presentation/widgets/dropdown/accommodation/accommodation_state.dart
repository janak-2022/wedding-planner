part of 'accommodation_cubit.dart';

@freezed
class AccommodationState with _$AccommodationState {
  const factory AccommodationState.initial() = _Initial;

  const factory AccommodationState.loading() = _Loading;

  const factory AccommodationState.success() = _Success;

  const factory AccommodationState.failed() = _Failed;
}
