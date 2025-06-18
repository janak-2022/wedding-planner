import 'package:perfect_wedding_planner/index.dart';

class UpdateWeddingUC extends UseCaseWithParams<BaseResponse, WeddingParams> {
  const UpdateWeddingUC(this._repository);

  final WeddingRepository _repository;

  @override
  ResultFuture<BaseResponse> call(WeddingParams params) =>
      _repository.updateWedding(params);
}
