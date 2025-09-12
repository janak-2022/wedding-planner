import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class OnboardingQuestionBudgetWidget extends StatelessWidget {
  const OnboardingQuestionBudgetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.items,
      builder: (context, snapshot, _) {
        final item = snapshot.firstWhere((e) => e.type == QuestionType.budget);

        return Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  WeddingQuestionWidget(
                    image: AppIcons.icWeddingBudget,
                    title: item.title,
                    description: item.description,
                    child: InputTextWidget(
                      controller: cubit.budget,
                      hintText: context.strings.enterAmount,
                      keyboardType: TextInputType.number,
                      prefixIcon: CurrencyIconWidget(),
                      textInputAction: TextInputAction.done,
                      autoValidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) =>
                          context.validator.validateBudget(value),
                    ),
                  ),
                ],
              ),
            ),
            QuestionsBottomButtonWidget(),
          ],
        );
      },
    );
  }
}
