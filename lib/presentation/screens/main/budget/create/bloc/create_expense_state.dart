part of 'create_expense_cubit.dart';

@freezed
class CreateExpenseState with _$CreateExpenseState {
  const factory CreateExpenseState.initial() = _Initial;

  const factory CreateExpenseState.loading() = _Loading;

  const factory CreateExpenseState.submit() = _Submit;

  const factory CreateExpenseState.success() = _Success;

  const factory CreateExpenseState.failed() = _Failed;
}

extension CreateExpenseStateX on CreateExpenseState {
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
      CreateExpenseState() => initial?.call() ?? orElse(),
    };
  }
}
