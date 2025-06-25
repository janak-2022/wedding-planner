import 'package:perfect_wedding_planner/index.dart';

class DeleteSuppliersUC extends UseCaseWithParams<BaseResponse, MoveDeleteParams> {
  const DeleteSuppliersUC(this._repository);

  final SupplierRepository _repository;

  @override
  ResultFuture<BaseResponse> call(MoveDeleteParams params) => _repository.deleteSuppliers(params);
}
