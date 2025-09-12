import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class OnboardingQuestionsScreen extends StatefulWidget {
  @override
  State<OnboardingQuestionsScreen> createState() =>
      _OnboardingQuestionsScreenState();
}

class _OnboardingQuestionsScreenState extends State<OnboardingQuestionsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<OnboardingQuestionsCubit>().init();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    return BlocBuilder<OnboardingQuestionsCubit, OnboardingQuestionsState>(
      buildWhen: (_, state) => state.maybeWhen(
        submit: () => false,
        orElse: () => true,
      ),
      builder: (context, state) => ValueListenableBuilder(
        valueListenable: cubit.page,
        builder: (context, snapshot, _) {
          return Scaffold(
            appBar: state.maybeWhen(
              loading: () => AppBar(),
              orElse: () => _buildAppBar(context),
            ),
            resizeToAvoidBottomInset: false,
            body: state.maybeWhen(
              loading: () => Center(child: LoadingWidget()),
              success: () => _QuestionContentWidget(),
              orElse: () => SizedBox.shrink(),
            ),
          );
        },
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    return AppBar(
      centerTitle: true,
      leading: cubit.page.value > 0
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
            background: cubit.page.value == i
                ? Theme.of(context).primaryColor
                : AppColors.cTabBackground,
            child: SizedBox(width: 26, height: 4),
          ),
        ),
      ),
    );
  }
}

class _QuestionContentWidget extends StatelessWidget {
  const _QuestionContentWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    return Form(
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
    );
  }
}
