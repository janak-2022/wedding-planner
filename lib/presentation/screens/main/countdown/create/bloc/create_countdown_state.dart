part of 'create_countdown_cubit.dart';

@freezed
class CreateCountdownState with _$CreateCountdownState {
  const factory CreateCountdownState.initial() = _Initial;

  const factory CreateCountdownState.loading() = _Loading;

  const factory CreateCountdownState.submit() = _Submit;

  const factory CreateCountdownState.success() = _Success;

  const factory CreateCountdownState.failed() = _Failed;
}