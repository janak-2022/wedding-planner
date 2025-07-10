part of 'budget_cubit.dart';

@freezed
class BudgetState with _$BudgetState {
  const factory BudgetState.initial() = _Initial;

  const factory BudgetState.loading() = _Loading;

  const factory BudgetState.refresh() = _Refresh;

  const factory BudgetState.success() = _Success;

  const factory BudgetState.failed(String message) = _Failed;
}

extension BudgetStateX on BudgetState {
  bool get isLoading => this is _Loading;
}
