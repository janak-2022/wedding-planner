part of 'profile_cubit.dart';

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState.initial() = _Initial;

  const factory ProfileState.refresh() = _Refreshing;

  const factory ProfileState.loading() = _Loading;

  const factory ProfileState.submit() = _Submit;

  const factory ProfileState.success(UserProfile data) = _Success;

  const factory ProfileState.failed(String message) = _Failed;
}