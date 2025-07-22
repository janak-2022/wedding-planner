part of 'submit_feedback_cubit.dart';

@freezed
class SubmitFeedbackState with _$SubmitFeedbackState {
  const factory SubmitFeedbackState.initial() = _Initial;

  const factory SubmitFeedbackState.loading() = _Loading;

  const factory SubmitFeedbackState.success() = _Success;

  const factory SubmitFeedbackState.failed() = _Failed;
}
