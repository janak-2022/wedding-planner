import 'package:perfect_wedding_planner/index.dart';

class UpdateSupplierUC extends UseCaseWithParams<GenericResponse<Supplier>, SupplierParams> {
  const UpdateSupplierUC(this._repository);

  final SupplierRepository _repository;

  @override
  ResultFuture<GenericResponse<Supplier>> call(SupplierParams params) =>
      _repository.updateSupplier(params);
}
