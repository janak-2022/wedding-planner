import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class OnboardingQuestionSeasonWidget extends StatelessWidget {
  const OnboardingQuestionSeasonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    final seasons = [
      context.strings.summer,
      context.strings.winter,
      context.strings.autumn,
      context.strings.spring,
    ];

    return Column(
      children: [
        WeddingQuestionWidget(
          title: context.strings.weddingSeasonTitle,
          description: context.strings.weddingSeasonSubtitle,
          child: ValueListenableBuilder(
            valueListenable: cubit.season,
            builder: (context, snapshot, _) {
              return ItemSelectionListWidget(
                items: seasons,
                value: snapshot.text,
                onChanged: (value, index) {
                  cubit.season.text = value;
                  cubit.onNextPressed(context);
                },
              );
            },
          ),
        ),
        Spacer(),
        QuestionsBottomButtonWidget(submit: false),
      ],
    );
  }
}
