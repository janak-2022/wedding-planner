part of 'profile_cubit.dart';

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState.initial() = _Initial;

  const factory ProfileState.refresh() = _Refreshing;

  const factory ProfileState.loading() = _Loading;

  const factory ProfileState.success(UserProfile data) = _Success;

  const factory ProfileState.failed(String message) = _Failed;
}

extension ProfileStateX on ProfileState {
  R when<R>({
    required R Function() initial,
    required R Function() refresh,
    required R Function() loading,
    required R Function(UserProfile data) success,
    required R Function(String message) failed,
  }) {
    return switch (this) {
      _Initial() => initial(),
      _Refreshing() => refresh(),
      _Loading() => loading(),
      _Success(:final data) => success(data),
      _Failed(:final message) => failed(message),
      ProfileState() => initial(),
    };
  }

  R maybeWhen<R>({
    R Function()? initial,
    R Function()? refresh,
    R Function()? loading,
    R Function(UserProfile data)? success,
    R Function(String message)? failed,
    required R Function() orElse,
  }) {
    return switch (this) {
      _Initial() => initial?.call() ?? orElse(),
      _Refreshing() => refresh?.call() ?? orElse(),
      _Loading() => loading?.call() ?? orElse(),
      _Success(:final data) => success?.call(data) ?? orElse(),
      _Failed(:final message) => failed?.call(message) ?? orElse(),
      ProfileState() => initial?.call() ?? orElse(),
    };
  }
}
