part of 'onboarding_questions_cubit.dart';

@freezed
class OnboardingQuestionsState with _$OnboardingQuestionsState {
  const factory OnboardingQuestionsState.initial() = _Initial;

  const factory OnboardingQuestionsState.loading() = _Loading;

  const factory OnboardingQuestionsState.submit() = _Submit;

  const factory OnboardingQuestionsState.success() = _Success;

  const factory OnboardingQuestionsState.failed() = _Failed;
}
