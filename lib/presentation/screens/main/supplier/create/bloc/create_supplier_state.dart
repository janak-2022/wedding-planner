part of 'create_supplier_cubit.dart';

@freezed
class CreateSupplierState with _$CreateSupplierState {
  const factory CreateSupplierState.initial() = _Initial;

  const factory CreateSupplierState.loading() = _Loading;

  const factory CreateSupplierState.submit() = _Submit;

  const factory CreateSupplierState.success() = _Success;

  const factory CreateSupplierState.failed() = _Failed;
}