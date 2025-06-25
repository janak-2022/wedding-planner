import 'package:perfect_wedding_planner/index.dart';

class GetSupplierDetailsUC extends UseCaseWithParams<GenericResponse<Supplier>, String> {
  const GetSupplierDetailsUC(this._repository);

  final SupplierRepository _repository;

  @override
  ResultFuture<GenericResponse<Supplier>> call(String params) =>
      _repository.getSupplierDetails(params);
}
