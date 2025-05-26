import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class OnboardingQuestionDateWidget extends StatelessWidget {
  const OnboardingQuestionDateWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    return WeddingQuestionWidget(
      image: AppIcons.icWeddingDate,
      title: context.strings.weddingDateTitle1,
      description: context.strings.weddingDateSubtitle,
      child: ValueListenableBuilder(
        valueListenable: cubit.date,
        builder: (context, snapshot, _) {
          return DatePickerWidget(
            hintText: context.strings.weddingDate,
            selected: snapshot,
            onDateChange: (value) => cubit.date.value = value,
            validator: (value) {
              return context.validator.validateEmptyField(
                value,
                context.strings.erWeddingDateEmpty,
              );
            },
          );
        },
      ),
    );
  }
}

class OnboardingQuestionYearWidget extends StatelessWidget {
  const OnboardingQuestionYearWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    final years = List.generate(5, (index) {
      return (DateTime.now().year + index).toString();
    });

    return WeddingQuestionWidget(
      title: context.strings.weddingYearTitle,
      description: context.strings.weddingYearSubtitle,
      child: ValueListenableBuilder(
        valueListenable: cubit.year,
        builder: (context, snapshot, _) {
          return ItemSelectionListWidget(
            value: snapshot.text,
            items: years..add(context.strings.other),
            onChanged: (value, index) => cubit.year.text = value,
          );
        },
      ),
    );
  }
}
