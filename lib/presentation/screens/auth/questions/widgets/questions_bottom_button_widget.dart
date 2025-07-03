import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class QuestionsBottomButtonWidget extends StatelessWidget {
  const QuestionsBottomButtonWidget({super.key, this.submit = true});

  final bool submit;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    return BlocBuilder<OnboardingQuestionsCubit, OnboardingQuestionsState>(
      builder: (context, state) {
        return BottomContainerWidget(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextButton(
                child: Text(context.strings.iDoNotKnowYet),
                onPressed: () => cubit.onSkipPressed(context),
              ),
              submit ? _NextButtonWidget() : SizedBox.shrink(),
            ],
          ),
        );
      },
    );
  }
}

class _NextButtonWidget extends StatelessWidget {
  const _NextButtonWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 16),
        ButtonWidget.elevated(
          text: context.strings.next,
          onPressed: () {
            if (cubit.formKey.currentState?.validate() ?? false) {
              cubit.onNextPressed(context);
            }
          },
          state: cubit.state.maybeWhen(
            loading: () => ButtonState.loading,
            orElse: () => ButtonState.enable,
          ),
          autoResize: false,
        ),
      ],
    );
  }
}
