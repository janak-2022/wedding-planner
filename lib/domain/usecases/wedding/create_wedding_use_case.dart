import 'package:perfect_wedding_planner/index.dart';

class CreateWeddingUC extends UseCaseWithParams<BaseResponse, WeddingParams> {
  const CreateWeddingUC(this._repository);

  final WeddingRepository _repository;

  @override
  ResultFuture<BaseResponse> call(WeddingParams params) =>
      _repository.createWedding(params);
}
