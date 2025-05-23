part of 'onboarding_questions_cubit.dart';

@freezed
class OnboardingQuestionsState with _$OnboardingQuestionsState {
  const factory OnboardingQuestionsState.initial() = _Initial;

  const factory OnboardingQuestionsState.loading() = _Loading;

  const factory OnboardingQuestionsState.success() = _Success;

  const factory OnboardingQuestionsState.failed() = _Failed;
}

extension QuestionnaireStateX on OnboardingQuestionsState {
  R maybeWhen<R>({
    R Function()? initial,
    R Function()? loading,
    R Function()? success,
    R Function()? failed,
    required R Function() orElse,
  }) {
    return switch (this) {
      _Initial() => initial?.call() ?? orElse(),
      _Loading() => loading?.call() ?? orElse(),
      _Success() => success?.call() ?? orElse(),
      _Failed() => failed?.call() ?? orElse(),
      OnboardingQuestionsState() => initial?.call() ?? orElse(),
    };
  }
}
