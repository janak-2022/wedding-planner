import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class OnboardingQuestionDayWidget extends StatelessWidget {
  const OnboardingQuestionDayWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    final days = [context.strings.monToThurs, context.strings.friToSun];

    return Column(
      children: [
        WeddingQuestionWidget(
          title: context.strings.weddingDayTitle,
          description: context.strings.weddingDaySubtitle,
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
        Spacer(),
        QuestionsBottomButtonWidget(submit: false),
      ],
    );
  }
}
