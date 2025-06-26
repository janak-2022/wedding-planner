import 'package:perfect_wedding_planner/index.dart';

class CreateSupplierUC extends UseCaseWithParams<GenericResponse<Supplier>, SupplierParams> {
  const CreateSupplierUC(this._repository);

  final SupplierRepository _repository;

  @override
  ResultFuture<GenericResponse<Supplier>> call(SupplierParams params) =>
      _repository.createSupplier(params);
}
