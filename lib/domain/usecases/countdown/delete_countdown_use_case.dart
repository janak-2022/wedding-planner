import 'package:perfect_wedding_planner/index.dart';

class DeleteCountdownUC extends UseCaseWithParams<BaseResponse, String> {
  const DeleteCountdownUC(this._repository);

  final CountdownRepository _repository;

  @override
  ResultFuture<BaseResponse> call(String params) =>
      _repository.deleteCountdown(params);
}
