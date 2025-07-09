import 'package:perfect_wedding_planner/index.dart';

class GetSuppliersUC
    extends UseCaseWithParams<List<Supplier>, PaginationParams> {
  const GetSuppliersUC(this._repository);

  final SupplierRepository _repository;

  @override
  ResultFuture<List<Supplier>> call(PaginationParams param) =>
      _repository.getSuppliers(param);
}
