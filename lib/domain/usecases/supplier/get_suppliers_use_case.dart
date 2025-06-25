import 'package:perfect_wedding_planner/index.dart';

class GetSuppliersUC
    extends UseCaseWithParams<GenericResponse<List<SupplierGroup>>, PaginationParams> {
  const GetSuppliersUC(this._repository);

  final SupplierRepository _repository;

  @override
  ResultFuture<GenericResponse<List<SupplierGroup>>> call(PaginationParams params) =>
      _repository.getSuppliers(params);
}
