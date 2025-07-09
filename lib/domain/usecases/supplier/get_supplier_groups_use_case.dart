import 'package:perfect_wedding_planner/index.dart';

class GetSupplierGroupsUC extends UseCaseWithParams<List<SupplierGroup>, PaginationParams> {
  const GetSupplierGroupsUC(this._repository);

  final SupplierRepository _repository;

  @override
  ResultFuture<List<SupplierGroup>> call(PaginationParams params) =>
      _repository.getSupplierGroups(params);
}
