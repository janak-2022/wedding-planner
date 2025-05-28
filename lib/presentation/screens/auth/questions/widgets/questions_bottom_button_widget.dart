import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class QuestionsBottomButtonWidget extends StatelessWidget {
  const QuestionsBottomButtonWidget({super.key});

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
              SizedBox(height: 16),
              ButtonWidget(
                text: context.strings.next,
                onPressed: () {
                  if (cubit.formKey.currentState?.validate() ?? false) {
                    cubit.onNextPressed(context);
                  }
                },
                state: state.maybeWhen(
                  loading: () => ButtonState.loading,
                  orElse: () => ButtonState.enable,
                ),
                autoResize: false,
              ),
            ],
          ),
        );
      },
    );
  }
}
