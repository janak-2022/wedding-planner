import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class OnboardingQuestionPartnerWidget extends StatefulWidget {
  const OnboardingQuestionPartnerWidget({super.key});

  @override
  State<OnboardingQuestionPartnerWidget> createState() =>
      _OnboardingQuestionPartnerWidgetState();
}

class _OnboardingQuestionPartnerWidgetState
    extends State<OnboardingQuestionPartnerWidget> {
  @override
  void initState() {
    super.initState();
    context.read<OnboardingQuestionsCubit>().initPartnerDetails(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.items,
      builder: (context, snapshot, _) {
        final item = snapshot.firstWhere((e) => e.type == QuestionType.partner);

        return Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  WeddingQuestionWidget(
                    image: AppIcons.icBrideGroom,
                    title: item.title,
                    description: item.description,
                    child: Column(
                      children: [
                        ValueListenableBuilder(
                          valueListenable: cubit.partnerType1,
                          builder: (context, snapshot, _) {
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: PartnerTypeSelectionWidget(
                                    value: snapshot,
                                    onChanged: (value) =>
                                        cubit.partnerType1.value = value,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  flex: 4,
                                  child: InputTextWidget(
                                    controller: cubit.partnerName1,
                                    hintText: snapshot == PartnerType.groom
                                        ? context.strings.enterGroomName
                                        : snapshot == PartnerType.bride
                                        ? context.strings.enterBrideName
                                        : context.strings.enterName,
                                    autoValidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    keyboardType: TextInputType.name,
                                    textInputAction: TextInputAction.next,
                                    textCapitalization:
                                        TextCapitalization.words,
                                    inputFormatters: [
                                      CapitalizeWordsFormatter(),
                                    ],
                                    validator: (value) {
                                      return context.validator
                                          .validateEmptyField(
                                            value,
                                            context.strings.erNameEmpty,
                                          );
                                    },
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 10),
                        ValueListenableBuilder(
                          valueListenable: cubit.partnerType2,
                          builder: (context, snapshot, _) {
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: PartnerTypeSelectionWidget(
                                    value: snapshot,
                                    onChanged: (value) =>
                                        cubit.partnerType2.value = value,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  flex: 4,
                                  child: InputTextWidget(
                                    controller: cubit.partnerName2,
                                    hintText: snapshot == PartnerType.groom
                                        ? context.strings.enterGroomName
                                        : snapshot == PartnerType.bride
                                        ? context.strings.enterBrideName
                                        : context.strings.enterName,
                                    autoValidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    keyboardType: TextInputType.name,
                                    textInputAction: TextInputAction.next,
                                    textCapitalization:
                                        TextCapitalization.words,
                                    inputFormatters: [
                                      CapitalizeWordsFormatter(),
                                    ],
                                    validator: (value) {
                                      return context.validator
                                          .validateEmptyField(
                                            value,
                                            context.strings.erNameEmpty,
                                          );
                                    },
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ],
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

class PartnerTypeSelectionWidget extends StatelessWidget {
  const PartnerTypeSelectionWidget({this.value, this.onChanged});

  final PartnerType? value;
  final void Function(PartnerType? value)? onChanged;

  @override
  Widget build(BuildContext context) {
    return CustomFormDropdownButton2<PartnerType>(
      value: value,
      dropdownItems: PartnerType.values,
      hint: context.strings.select,
      hintIcon: SizedBox(
        width: 20,
        height: 20,
        child: SvgPicture.asset(AppIcons.icPersonMale, fit: BoxFit.contain),
      ),
      onChanged: (value) => onChanged?.call(value),
      itemBuilder: (item, index) {
        return Row(
          children: [
            SizedBox(
              width: 20,
              height: 20,
              child: SvgPicture.asset(item.icon, fit: BoxFit.contain),
            ),
            const SizedBox(width: 10),
            Text(
              item.localizedValue(context),
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w500,
                color: AppColors.cTextLight,
              ),
            ),
          ],
        );
      },
    );
  }
}
