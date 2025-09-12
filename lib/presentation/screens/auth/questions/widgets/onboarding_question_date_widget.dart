import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class OnboardingQuestionDateWidget extends StatelessWidget {
  const OnboardingQuestionDateWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.items,
      builder: (context, snapshot, _) {
        final item = snapshot.firstWhere((e) => e.type == QuestionType.date);

        return Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  WeddingQuestionWidget(
                    image: AppIcons.icWeddingDate,
                    title: item.title,
                    description: item.description,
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
                  ),
                ],
              ),
            ),
            QuestionsBottomButtonWidget(),
          ],
        );
      },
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
    })..add(context.strings.other);

    return ValueListenableBuilder(
      valueListenable: cubit.items,
      builder: (context, snapshot, _) {
        final item = snapshot.firstWhere((e) => e.type == QuestionType.year);

        return Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  WeddingQuestionWidget(
                    title: item.title,
                    description: item.description,
                    child: ValueListenableBuilder(
                      valueListenable: cubit.year,
                      builder: (context, snapshot, child) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ItemSelectionListWidget(
                              value: snapshot.text,
                              items: years,
                              onChanged: (value, index) {
                                cubit.year.text = value;
                                cubit.onNextPressed(context);
                              },
                            ),
                            ...snapshot.text == context.strings.other
                                ? [
                                    SizedBox(height: 10),
                                    child ?? const SizedBox(),
                                  ]
                                : [],
                          ],
                        );
                      },
                      child: InputTextWidget(
                        controller: cubit.otherYear,
                        hintText: context.strings.enterWeddingYear,
                        keyboardType: TextInputType.number,
                        prefixIcon: SvgPicture.asset(AppIcons.icCalendar),
                        maxLength: 4,
                        textInputAction: TextInputAction.done,
                        autoValidateMode: AutovalidateMode.onUserInteraction,
                        validator: (value) =>
                            context.validator.validateWeddingYear(value),
                      ),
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
