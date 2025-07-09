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

Future<Budget?> showSelectBudgetAlert(
  BuildContext context,
  GetBudgetsUC getBudgetsUC,
) async {
  return await showCustomDialog<Budget>(
    context,
    icon: AppIcons.icMoney,
    title: context.strings.payment,
    message: context.strings.linkToBudgetMessage,
    actions: _SelectBudgetAlertWidget(getBudgetsUC: getBudgetsUC),
  );
}

class _SelectBudgetAlertWidget extends StatefulWidget {
  const _SelectBudgetAlertWidget({required this.getBudgetsUC});

  final GetBudgetsUC getBudgetsUC;

  @override
  State<_SelectBudgetAlertWidget> createState() =>
      _SelectBudgetAlertWidgetState();
}

class _SelectBudgetAlertWidgetState extends State<_SelectBudgetAlertWidget> {
  final loading = ValueNotifier(false);
  final budgets = ValueNotifier<List<Budget>>([]);
  final selected = ValueNotifier<Budget?>(null);
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _getBudgets();
  }

  Future<void> _getBudgets() async {
    loading.value = true;
    (await widget.getBudgetsUC(PaginationParams())).fold(
      (error) => loading.value = false,
      (response) {
        budgets.value = response;
        loading.value = false;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: loading,
      builder: (context, isLoading, _) {
        if (isLoading) {
          return const SizedBox(
            height: 100,
            child: Center(child: LoadingWidget()),
          );
        }

        return Column(
          children: [
            ValueListenableBuilder<List<Budget>>(
              valueListenable: budgets,
              builder: (context, budgetList, _) {
                return ValueListenableBuilder<Budget?>(
                  valueListenable: selected,
                  builder: (context, value, _) {
                    return Form(
                      key: formKey,
                      child: CustomFormDropdownButton2<Budget>(
                        hint: context.strings.selectYourBudget,
                        value: value,
                        dropdownItems: budgetList,
                        onChanged: (item) => selected.value = item,
                        itemHeight: 50,
                        validator: (item) => item == null
                            ? context.strings.erSelectBudget
                            : null,
                        itemBuilder: (item, index) {
                          final isSelected = value?.id == item.id;

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    item.title,
                                    style: context.textStyles.textStyle16
                                        .copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: isSelected
                                              ? AppColors.cTextDark
                                              : AppColors.cTextLight,
                                          height: 1,
                                        ),
                                  ),
                                  Spacer(),
                                  CurrencyIconWidget(
                                    size: 12,
                                    color: isSelected
                                        ? AppColors.cTextDark
                                        : AppColors.cTextLight,
                                  ),
                                  Text(
                                    item.budgetAllocated.toString(),
                                    style: context.textStyles.textStyle12
                                        .copyWith(
                                          fontWeight: FontWeight.w500,
                                          color: isSelected
                                              ? AppColors.cTextDark
                                              : AppColors.cTextLight,
                                          height: 0.5,
                                        ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 6),
                              Text(
                                item.category?.name ?? '-',
                                style: context.textStyles.textStyle12.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: isSelected
                                      ? AppColors.cTextDark
                                      : AppColors.cTextLight,
                                  height: 1,
                                ),
                              ),
                            ],
                          );
                        },
                        selectedItemBuilder: (item, index) {
                          return Row(
                            children: [
                              Text(
                                item.title,
                                style: context.textStyles.textStyle16,
                              ),
                            ],
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 20),
            ButtonWidget.elevated(
              text: context.strings.save,
              autoResize: false,
              onPressed: () {
                if (formKey.currentState?.validate() ?? false) {
                  context.pop(selected.value);
                }
              },
            ),
          ],
        );
      },
    );
  }
}
