import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class OnboardingQuestionsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => cubit.onBackPressed(),
        ),
      ),
      bottomNavigationBar: QuestionsBottomButtonWidget(),
      body: Form(
        key: cubit.formKey,
        child: PageView(
          controller: cubit.controller,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            OnboardingQuestionDateTypeWidget(),
            OnboardingQuestionDateWidget(),
            OnboardingQuestionPartnerWidget(),
            OnboardingQuestionSeasonWidget(),
            OnboardingQuestionDayWidget(),
            OnboardingQuestionBudgetWidget(),
          ],
        ),
      ),
    );
  }
}
