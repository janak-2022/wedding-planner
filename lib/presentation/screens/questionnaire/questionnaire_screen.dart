import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class QuestionnaireScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      appBar: AppBarWidget(),
      bottomNavigationBar: BottomContainerWidget(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextButtonWidget(
              text: context.strings.iDoNotKnowYet,
              onPressed: () => {},
            ),
            SizedBox(height: 16),
            ButtonWidget(
              text: context.strings.next,
              onPressed: () => {},
              autoResize: false,
            ),
          ],
        ),
      ),
      body: _QuestionWidget(
        image: AppIcons.icWeddingDate,
        question: context.strings.weddingDateTitle,
        description: context.strings.weddingDateSubtitle,
        content: _WeddingDateWidget(),
        info:
            "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
      ),
      // _QuestionWidget(
      //   image: AppIcons.icBrideGroom,
      //   question: context.strings.aboutSoulMateTitle,
      //   description:
      //       context.strings.aboutSoulMateSubtitle,
      //   content: Container(),
      // ),
      // _QuestionWidget(
      //   question: context.strings.weddingYearTitle,
      //   description:
      //       context.strings.weddingYearSubtitle,
      //   content: Container(),
      // ),
      // _QuestionWidget(
      //   question: context.strings.weddingSeasonTitle,
      //   description: context.strings.weddingSeasonSubtitle,
      //   content: Container(),
      // ),
      // _QuestionWidget(
      //   question: context.strings.weddingDayTitle,
      //   description: context.strings.weddingDaySubtitle,
      //   content: Container(),
      // ),
      // _QuestionWidget(
      //   image: AppIcons.icWeddingBudget,
      //   question: context.strings.weddingBudgetTitle,
      //   description: context.strings.weddingBudgetSubtitle,
      //   content: _WeddingBudgetWidget(),
      //   info: "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
      // ),
    );
  }
}

class _QuestionWidget extends StatelessWidget {
  final String? image;
  final String question;
  final String description;
  final Widget content;
  final String? info;

  const _QuestionWidget({
    this.image,
    required this.question,
    required this.description,
    required this.content,
    this.info,
  });

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      bottomNavigationBar:
          info != null
              ? BottomContainerWidget(
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 14, horizontal: 14),
                  decoration: BoxDecoration(
                    color: AppColors.pinkPrimarySwatch.shade50,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(AppIcons.icInfoPink),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          info ?? "",
                          style: context.textStyles.textStyle10.copyWith(
                            color: AppColors.cTextLight,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              : null,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ...image != null
                ? [SvgPicture.asset(image ?? ""), SizedBox(height: 20)]
                : [],
            Text(
              question,
              style: context.textStyles.textStyle28.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10),
            Text(description, style: context.textStyles.textStyle14),
            SizedBox(height: 16),
            content,
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _WeddingBudgetWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<QuestionnaireCubit>();

    return Form(
      key: cubit.budgetFormKey,
      child: InputTextWidget(
        controller: cubit.amount,
        hintText: context.strings.enterAmount,
        keyboardType: TextInputType.number,
        prefixIcon: SvgPicture.asset(AppIcons.icCurrency),
        textInputAction: TextInputAction.done,
        validator: (value) {
          return context.validator.validateEmptyField(
            value,
            context.strings.erAmountEmpty,
          );
        },
      ),
    );
  }
}

class _WeddingDateWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<QuestionnaireCubit>();

    return Form(
      key: cubit.dateFormKey,
      child: DatePickerWidget(
        hintText: context.strings.weddingDate,
        onDateChange: (value) {},
        validator: (value) {
          return context.validator.validateEmptyField(
            value,
            context.strings.erWeddingDateEmpty,
          );
        },
      ),
    );
  }
}
