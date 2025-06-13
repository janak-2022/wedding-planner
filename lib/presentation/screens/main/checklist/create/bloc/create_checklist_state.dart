part of 'create_checklist_cubit.dart';

@freezed
class CreateChecklistState with _$CreateChecklistState {
  const factory CreateChecklistState.initial() = _Initial;

  const factory CreateChecklistState.loading() = _Loading;

  const factory CreateChecklistState.submit() = _Submit;

  const factory CreateChecklistState.success() = _Success;

  const factory CreateChecklistState.failed() = _Failed;
}

extension CreateChecklistStateX on CreateChecklistState {
  R maybeWhen<R>({
    R Function()? initial,
    R Function()? loading,
    R Function()? submit,
    R Function()? success,
    R Function()? failed,
    required R Function() orElse,
  }) {
    return switch (this) {
      _Initial() => initial?.call() ?? orElse(),
      _Loading() => loading?.call() ?? orElse(),
      _Submit() => submit?.call() ?? orElse(),
      _Success() => success?.call() ?? orElse(),
      _Failed() => failed?.call() ?? orElse(),
      CreateChecklistState() => initial?.call() ?? orElse(),
    };
  }
}
