part of 'create_supplier_cubit.dart';

@freezed
class CreateSupplierState with _$CreateSupplierState {
  const factory CreateSupplierState.initial() = _Initial;

  const factory CreateSupplierState.loading() = _Loading;

  const factory CreateSupplierState.submit() = _Submit;

  const factory CreateSupplierState.success() = _Success;

  const factory CreateSupplierState.failed() = _Failed;
}

extension CreateSupplierStateX on CreateSupplierState {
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
      CreateSupplierState() => initial?.call() ?? orElse(),
    };
  }
}
