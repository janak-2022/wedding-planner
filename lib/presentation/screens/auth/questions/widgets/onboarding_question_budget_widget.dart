import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class OnboardingQuestionBudgetWidget extends StatelessWidget {
  const OnboardingQuestionBudgetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    return WeddingQuestionWidget(
      image: AppIcons.icWeddingBudget,
      title: context.strings.weddingBudgetTitle,
      description: context.strings.weddingBudgetSubtitle,
      child: InputTextWidget(
        controller: cubit.budget,
        hintText: context.strings.enterAmount,
        keyboardType: TextInputType.number,
        prefixIcon: SvgPicture.asset(AppIcons.icCurrencyEuro),
        textInputAction: TextInputAction.done,
        validator: (value) {
          return context.validator.validateEmptyField(
            value,
            context.strings.erAmountEmpty,
          );
        },
      ),
    );
  }
}
