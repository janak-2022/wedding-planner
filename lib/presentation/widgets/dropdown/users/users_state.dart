part of 'users_cubit.dart';

@freezed
class UsersState with _$UsersState {
  const factory UsersState.initial() = _Initial;

  const factory UsersState.loading() = _Loading;

  const factory UsersState.success() = _Success;

  const factory UsersState.failed() = _Failed;
}
