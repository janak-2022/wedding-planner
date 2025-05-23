import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class OnboardingQuestionsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();
    final List<_RoleItem> roles = [
      _RoleItem('Bride', AppIcons.iconFemale),
      _RoleItem('Groom', AppIcons.iconMale),
      _RoleItem('Other', AppIcons.iconOther),
    ];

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
              onPressed: () {
                if (cubit.currentPage < 5 - 1) {
                  cubit.currentPage++;
                  cubit.controller.animateToPage(
                    cubit.currentPage,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                }
              },
              autoResize: false,
            ),
          ],
        ),
      ),
      body: PageView(
        controller: cubit.controller,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          _QuestionWidget(
            image: AppIcons.icWeddingDate,
            question: context.strings.weddingDateTitle,
            description: context.strings.weddingDateSubtitle,
            content: _WeddingDateWidget(),
            info:
                "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
          ),

          _QuestionWidget(
            image: AppIcons.icBrideGroom,
            question: context.strings.aboutSoulMateTitle,
            description: context.strings.aboutSoulMateSubtitle,
            content: Column(
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: 150,
                      height: 60,
                      child: CustomDropdownButton2<_RoleItem>(
                        hint: 'select',
                        value: roles.first,
                        dropdownItems: roles,
                        onChanged: (value) {},
                        itemBuilder: (item) {
                          return Row(
                            children: [
                              SvgPicture.asset(item.icon),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  item.label,
                                  style: TextStyle(
                                    color: Colors.grey[700],
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    SizedBox(width: 12),
                    // TextField
                    Expanded(
                      child: InputTextWidget(
                        controller: cubit.nameController,
                        hintText:
                            cubit.selectedRole == null
                                ? 'Enter Name'
                                : 'Enter ${cubit.selectedRole!} Name',
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    SizedBox(
                      width: 150,
                      height: 60,
                      child: CustomDropdownButton2<_RoleItem>(
                        hint: 'Select',
                        value: roles.first,
                        dropdownItems: roles,
                        onChanged: (value) {},
                        itemBuilder: (item) {
                          return Row(
                            children: [
                              SvgPicture.asset(item.icon),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  item.label,
                                  style: TextStyle(
                                    color: Colors.grey[700],
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    SizedBox(width: 12),
                    // TextField
                    Expanded(
                      child: InputTextWidget(
                        controller: cubit.nameController,
                        hintText:
                            cubit.selectedRole == null
                                ? 'Enter Name'
                                : 'Enter ${cubit.selectedRole!} Name',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          _QuestionWidget(
            image: AppIcons.icBrideGroom,
            question: context.strings.weddingYearTitle,
            description: context.strings.weddingYearSubtitle,
            content: _WeddingYearList(),
          ),
          _QuestionWidget(
            question: context.strings.weddingSeasonTitle,
            description: context.strings.weddingSeasonSubtitle,
            content: _WeddingSessionList(),
          ),
          _QuestionWidget(
            question: context.strings.weddingDayTitle,
            description: context.strings.weddingDaySubtitle,
            content: _WeddingDayList(),
          ),
          _QuestionWidget(
            image: AppIcons.icWeddingBudget,
            question: context.strings.weddingBudgetTitle,
            description: context.strings.weddingBudgetSubtitle,
            content: _WeddingBudgetWidget(),
            info:
                "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
          ),
        ],
      ),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...image != null
                ? [
                  Center(child: SvgPicture.asset(image ?? "")),
                  SizedBox(height: 20),
                ]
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
    final cubit = context.read<OnboardingQuestionsCubit>();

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
    final cubit = context.read<OnboardingQuestionsCubit>();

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

class _WeddingSoulMateWidget extends StatelessWidget {
  final List<_RoleItem> roles;
  final String? selected;
  final ValueChanged<String> onChanged;

  const _WeddingSoulMateWidget({
    required this.roles,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<_RoleItem>(
      offset: Offset(0, 50),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      itemBuilder:
          (context) =>
              roles
                  .map(
                    (role) => PopupMenuItem<_RoleItem>(
                      value: role,

                      child: Row(
                        children: [
                          SvgPicture.asset(role.icon),
                          SizedBox(width: 8),
                          Text(role.label),
                        ],
                      ),
                    ),
                  )
                  .toList(),
      onSelected: (role) => onChanged(role.label),
      child: Container(
        width: 130,
        height: 50,

        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.green.shade100),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            Icon(
              // selected == null
              Icons.person_outline,
              // : roles.firstWhere((r) => r.label == selected).icon,
              color: Colors.grey[700],
            ),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                selected ?? 'Select',
                style: TextStyle(
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Icon(Icons.keyboard_arrow_down, color: Colors.grey[700]),
          ],
        ),
      ),
    );
  }
}

class _WeddingYearList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    return SizedBox(
      height: 522,
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: cubit.options.value.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          return ValueListenableBuilder(
            valueListenable: cubit.selectedValue,
            builder: (context, value1, child) {
              return Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color:
                      index == value1 ? const Color(0xFFF2F7F6) : Colors.white,
                  border: Border.all(
                    color:
                        index == value1
                            ? const Color(0xFF4CB6AC)
                            : const Color(0xFFE6E6E6),
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 4,
                  ),
                  title: Text(
                    cubit.options.value[index],
                    style: const TextStyle(fontSize: 18),
                  ),
                  trailing: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color:
                            index == value1
                                ? const Color(0xFF4CB6AC)
                                : const Color(0xFFE6E6E6),
                        width: 2,
                      ),
                      color: Colors.white,
                    ),
                    child:
                        index == value1
                            ? Center(
                              child: Container(
                                width: 14,
                                height: 14,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF4CB6AC),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            )
                            : null,
                  ),
                  onTap: () {
                    cubit.selectedValue.value = index;
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _WeddingSessionList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    return SizedBox(
      height: 522,
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: cubit.optionsSession.value.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          return ValueListenableBuilder(
            valueListenable: cubit.selectedValueSession,
            builder: (context, value1, child) {
              return Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color:
                      index == value1 ? const Color(0xFFF2F7F6) : Colors.white,
                  border: Border.all(
                    color:
                        index == value1
                            ? const Color(0xFF4CB6AC)
                            : const Color(0xFFE6E6E6),
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 4,
                  ),
                  title: Text(
                    cubit.optionsSession.value[index],
                    style: const TextStyle(fontSize: 18),
                  ),
                  trailing: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color:
                            index == value1
                                ? const Color(0xFF4CB6AC)
                                : const Color(0xFFE6E6E6),
                        width: 2,
                      ),
                      color: Colors.white,
                    ),
                    child:
                        index == value1
                            ? Center(
                              child: Container(
                                width: 14,
                                height: 14,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF4CB6AC),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            )
                            : null,
                  ),
                  onTap: () {
                    cubit.selectedValueSession.value = index;
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _WeddingDayList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingQuestionsCubit>();

    return SizedBox(
      height: 522,
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: cubit.optionsDay.value.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          return ValueListenableBuilder(
            valueListenable: cubit.selectedValueDay,
            builder: (context, value1, child) {
              return Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color:
                      index == value1 ? const Color(0xFFF2F7F6) : Colors.white,
                  border: Border.all(
                    color:
                        index == value1
                            ? const Color(0xFF4CB6AC)
                            : const Color(0xFFE6E6E6),
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 4,
                  ),
                  title: Text(
                    cubit.optionsDay.value[index],
                    style: const TextStyle(fontSize: 18),
                  ),
                  trailing: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color:
                            index == value1
                                ? const Color(0xFF4CB6AC)
                                : const Color(0xFFE6E6E6),
                        width: 2,
                      ),
                      color: Colors.white,
                    ),
                    child:
                        index == value1
                            ? Center(
                              child: Container(
                                width: 14,
                                height: 14,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF4CB6AC),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            )
                            : null,
                  ),
                  onTap: () {
                    cubit.selectedValueDay.value = index;
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _RoleItem {
  final String label;
  final String icon;

  _RoleItem(this.label, this.icon);
}
