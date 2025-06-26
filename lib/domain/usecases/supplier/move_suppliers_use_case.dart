import 'package:perfect_wedding_planner/index.dart';

class MoveSuppliersUC extends UseCaseWithParams<BaseResponse, MoveDeleteParams> {
  const MoveSuppliersUC(this._repository);

  final SupplierRepository _repository;

  @override
  ResultFuture<BaseResponse> call(MoveDeleteParams params) =>
      _repository.moveSuppliers(params);
}
