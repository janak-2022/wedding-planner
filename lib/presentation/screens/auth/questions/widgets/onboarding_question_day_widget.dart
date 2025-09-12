import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class OnboardingQuestionDayWidget extends StatelessWidget {
  const OnboardingQuestionDayWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    final days = [context.strings.monToThurs, context.strings.friToSun];

    return ValueListenableBuilder(
      valueListenable: cubit.items,
      builder: (context, snapshot, _) {
        final item = snapshot.firstWhere((e) => e.type == QuestionType.day);

        return Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  WeddingQuestionWidget(
                    title: item.title,
                    description: item.description,
                    child: ValueListenableBuilder(
                      valueListenable: cubit.day,
                      builder: (context, snapshot, _) {
                        return ItemSelectionListWidget(
                          items: days,
                          value: snapshot.text,
                          onChanged: (value, index) {
                            cubit.day.text = value;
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
