import 'package:perfect_wedding_planner/index.dart';

class DeleteSupplierUC extends UseCaseWithParams<BaseResponse, String> {
  const DeleteSupplierUC(this._repository);

  final SupplierRepository _repository;

  @override
  ResultFuture<BaseResponse> call(String params) => _repository.deleteSupplier(params);
}
