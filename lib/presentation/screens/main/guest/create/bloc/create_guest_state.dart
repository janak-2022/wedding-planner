part of 'create_guest_cubit.dart';

@freezed
class CreateGuestState with _$CreateGuestState {
  const factory CreateGuestState.initial() = _Initial;

  const factory CreateGuestState.loading() = _Loading;

  const factory CreateGuestState.success() = _Success;

  const factory CreateGuestState.failed() = _Failed;
}

extension CreateGuestStateX on CreateGuestState {
  R maybeWhen<R>({
    R Function()? initial,
    R Function()? loading,
    R Function()? success,
    R Function()? failed,
    required R Function() orElse,
  }) {
    return switch (this) {
      _Initial() => initial?.call() ?? orElse(),
      _Loading() => loading?.call() ?? orElse(),
      _Success() => success?.call() ?? orElse(),
      _Failed() => failed?.call() ?? orElse(),
      CreateGuestState() => initial?.call() ?? orElse(),
    };
  }
}
