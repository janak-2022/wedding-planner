part of 'create_expense_cubit.dart';

@freezed
class CreateExpenseState with _$CreateExpenseState {
  const factory CreateExpenseState.initial() = _Initial;

  const factory CreateExpenseState.loading() = _Loading;

  const factory CreateExpenseState.submit() = _Submit;

  const factory CreateExpenseState.success() = _Success;

  const factory CreateExpenseState.failed() = _Failed;
}