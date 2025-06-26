import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

Future<bool?> showBudgetLinkAlert(BuildContext context) async {
  return await showCustomDialog<bool>(
    context,
    icon: AppIcons.icBudgetOutline,
    title: context.strings.linkToBudget,
    message: context.strings.linkToBudgetConfirmationMessage,
    actions: Column(
      children: [
        ButtonWidget.elevated(
          text: context.strings.yesMergeWithExisting,
          autoResize: false,
          onPressed: () => context.pop(true),
        ),
        SizedBox(height: 16),
        ButtonWidget.outline(
          text: context.strings.noCreateNewBudget,
          autoResize: false,
          onPressed: () => context.pop(false),
        ),
      ],
    ),
  );
}

Future<Budget> showSelectBudgetAlert(BuildContext context) async {
  final result = await showCustomDialog<Budget>(
    context,
    icon: AppIcons.icMoney,
    title: context.strings.payment,
    message: context.strings.linkToBudgetMessage,
    actions: Column(
      children: [
        CustomFormDropdownButton2(
          hint: context.strings.selectYourBudget,
          value: null,
          dropdownItems: [],
          onChanged: (item) {},
          itemBuilder: (item, index) {
            return Row();
          },
        ),
        SizedBox(height: 16),
        ButtonWidget.elevated(
          text: context.strings.save,
          autoResize: false,
          onPressed: () => context.pop(),
        ),
      ],
    ),
  );

  return Budget();
}
