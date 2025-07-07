import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class OnboardingQuestionBudgetWidget extends StatelessWidget {
  const OnboardingQuestionBudgetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    return Column(
      children: [
        Expanded(
          child: ListView(
            children: [
              WeddingQuestionWidget(
                image: AppIcons.icWeddingBudget,
                title: context.strings.weddingBudgetTitle,
                description: context.strings.weddingBudgetSubtitle,
                child: InputTextWidget(
                  controller: cubit.budget,
                  hintText: context.strings.enterAmount,
                  keyboardType: TextInputType.number,
                  prefixIcon: CurrencyIconWidget(),
                  textInputAction: TextInputAction.done,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) => context.validator.validateBudget(value),
                ),
              ),
            ],
          ),
        ),
        QuestionsBottomButtonWidget(),
      ],
    );
  }
}
