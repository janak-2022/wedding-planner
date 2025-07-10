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
  bool get isLoading => this is _Loading;
}
