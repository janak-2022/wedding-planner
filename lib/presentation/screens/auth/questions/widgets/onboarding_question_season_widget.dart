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

    return ValueListenableBuilder(
      valueListenable: cubit.items,
      builder: (context, snapshot, _) {
        final item = snapshot.firstWhere((e) => e.type == QuestionType.season);

        return Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  WeddingQuestionWidget(
                    title: item.title,
                    description: item.description,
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
                ],
              ),
            ),
            QuestionsBottomButtonWidget(submit: false),
          ],
        );
      },
    );
  }
}
