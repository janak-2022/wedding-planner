import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class OnboardingQuestionDateTypeWidget extends StatelessWidget {
  const OnboardingQuestionDateTypeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    return WeddingQuestionWidget(
      image: AppIcons.icWeddingDate,
      title: context.strings.weddingDateTitle1,
      description: context.strings.weddingDateSubtitle1,
      child: ValueListenableBuilder(
        valueListenable: cubit.haveWeddingDate,
        builder: (context, snapshot, _) {
          return ItemSelectionListWidget(
            value: snapshot ? context.strings.yes : context.strings.no,
            items: [context.strings.yes, context.strings.no],
            onChanged: (value, index) {
              final cubit = context.read<OnboardingQuestionsCubit>();
              cubit.haveWeddingDate.value = index == 0;
            },
          );
        },
      ),
    );
  }
}

class OnboardingQuestionDateWidget extends StatelessWidget {
  const OnboardingQuestionDateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.haveWeddingDate,
      builder: (context, snapshot, _) {
        return snapshot
            ? _OnboardingQuestionDatePickerWidget()
            : _OnboardingQuestionYearWidget();
      },
    );

    return const Placeholder();
  }
}

class _OnboardingQuestionDatePickerWidget extends StatelessWidget {
  const _OnboardingQuestionDatePickerWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    return WeddingQuestionWidget(
      image: AppIcons.icWeddingDate,
      title: context.strings.weddingDateTitle,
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

class _OnboardingQuestionYearWidget extends StatelessWidget {
  const _OnboardingQuestionYearWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    final years = List.generate(5, (index) {
      return ((DateTime.now().year + 1) + index).toString();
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
