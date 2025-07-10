part of 'create_guest_cubit.dart';

@freezed
class CreateGuestState with _$CreateGuestState {
  const factory CreateGuestState.initial() = _Initial;

  const factory CreateGuestState.loading() = _Loading;

  const factory CreateGuestState.submit() = _Submit;

  const factory CreateGuestState.success() = _Success;

  const factory CreateGuestState.failed() = _Failed;
}
