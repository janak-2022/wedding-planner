import 'package:perfect_wedding_planner/index.dart';

class FeatureRequestUC extends UseCaseWithParams<BaseResponse, FeatureParams> {
  const FeatureRequestUC(this._repository);

  final SettingsRepository _repository;

  @override
  ResultFuture<BaseResponse> call(FeatureParams params) =>
      _repository.featureRequest(params);
}
