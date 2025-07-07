import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class OnboardingQuestionsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.page,
      builder: (context, snapshot, _) {
        return Scaffold(
          appBar: AppBar(
            centerTitle: true,
            leading: snapshot > 0
                ? IconButton(
                    icon: Icon(Icons.arrow_back_ios_new_rounded),
                    style: IconButton.styleFrom(minimumSize: Size(40, 40)),
                    onPressed: () => cubit.onBackPressed(context),
                  )
                : null,
            title: Wrap(
              spacing: 5,
              alignment: WrapAlignment.center,
              children: List.generate(
                cubit.date.value != null ? 3 : 6,
                (i) => ContainerWidget(
                  padding: EdgeInsets.zero,
                  background: snapshot == i
                      ? Theme.of(context).primaryColor
                      : AppColors.cTabBackground,
                  child: SizedBox(width: 26, height: 4),
                ),
              ),
            ),
          ),
          resizeToAvoidBottomInset: false,
          body: Form(
            key: cubit.formKey,
            child: ValueListenableBuilder(
              valueListenable: cubit.date,
              builder: (context, snapshot, _) {
                return PageView(
                  controller: cubit.controller,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    OnboardingQuestionDateWidget(),
                    ...snapshot == null
                        ? [
                            OnboardingQuestionYearWidget(),
                            OnboardingQuestionSeasonWidget(),
                            OnboardingQuestionDayWidget(),
                          ]
                        : [],
                    OnboardingQuestionPartnerWidget(),
                    OnboardingQuestionBudgetWidget(),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}
