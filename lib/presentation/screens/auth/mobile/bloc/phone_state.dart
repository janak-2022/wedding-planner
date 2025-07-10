part of 'phone_cubit.dart';

@freezed
class PhoneState with _$PhoneState {
  const factory PhoneState.initial() = _Initial;

  const factory PhoneState.loading() = _Loading;

  const factory PhoneState.resend() = _Resend;

  const factory PhoneState.success() = _Success;

  const factory PhoneState.failed() = _Failed;
}