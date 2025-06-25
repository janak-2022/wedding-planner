import 'package:perfect_wedding_planner/index.dart';

class SearchSupplierUC extends UseCaseWithParams<PaginationData<Supplier>, PaginationParams> {
  const SearchSupplierUC(this._repository);

  final SupplierRepository _repository;

  @override
  ResultFuture<PaginationData<Supplier>> call(PaginationParams params) =>
      _repository.searchSupplier(params);
}
