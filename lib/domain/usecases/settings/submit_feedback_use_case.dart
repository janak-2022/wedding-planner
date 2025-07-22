import 'package:perfect_wedding_planner/index.dart';

class SubmitFeedbackUC extends UseCaseWithParams<BaseResponse, FeedbackParams> {
  const SubmitFeedbackUC(this._repository);

  final SettingsRepository _repository;

  @override
  ResultFuture<BaseResponse> call(FeedbackParams params) =>
      _repository.submitFeedback(params);
}
