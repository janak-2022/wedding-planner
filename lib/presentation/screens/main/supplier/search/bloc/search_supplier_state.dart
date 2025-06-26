part of 'search_supplier_cubit.dart';

@freezed
class SearchSupplierState with _$SearchSupplierState {
  const factory SearchSupplierState.initial() = _Initial;
  const factory SearchSupplierState.loading() = _Loading;
  const factory SearchSupplierState.success() = _Success;
  const factory SearchSupplierState.failed() = _Failed;
}

extension SearchSupplierStateX on SearchSupplierState {
  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function() success,
    required R Function() failed,
  }) {
    return switch (this) {
      _Initial() => initial(),
      _Loading() => loading(),
      _Success() => success(),
      _Failed() => failed(),
      SearchSupplierState() => initial(),
    };
  }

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
      SearchSupplierState() => initial?.call() ?? orElse(),
    };
  }

  bool get isLoading => this is _Loading;
}
