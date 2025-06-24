part of 'supplier_cubit.dart';

@freezed
class SupplierState with _$SupplierState {
  const factory SupplierState.initial() = _Initial;

  const factory SupplierState.loading() = _Loading;

  const factory SupplierState.refresh() = _Refresh;

  const factory SupplierState.success() = _Success;

  const factory SupplierState.failed(String message) = _Failed;
}

extension SupplierStateX on SupplierState {
  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function() refresh,
    required R Function() success,
    required R Function(String message) failed,
  }) {
    return switch (this) {
      _Initial() => initial(),
      _Loading() => loading(),
      _Refresh() => refresh(),
      _Success() => success(),
      _Failed(:final message) => failed(message),
      SupplierState() => initial(),
    };
  }

  R maybeWhen<R>({
    R Function()? initial,
    R Function()? loading,
    R Function()? refresh,
    R Function()? success,
    R Function(String message)? failed,
    required R Function() orElse,
  }) {
    return switch (this) {
      _Initial() => initial?.call() ?? orElse(),
      _Loading() => loading?.call() ?? orElse(),
      _Refresh() => refresh?.call() ?? orElse(),
      _Success() => success?.call() ?? orElse(),
      _Failed(:final message) => failed?.call(message) ?? orElse(),
      SupplierState() => initial?.call() ?? orElse(),
    };
  }

  bool get isLoading => this is _Loading;

  bool get isRefreshing => this is _Refresh;
}
