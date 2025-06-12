import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreateExpenseScreen extends StatelessWidget {
  const CreateExpenseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.addExpanse),
      bottomNavigationBar: _BudgetBottomBarWidget(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _BudgetExpanseTitleWidget(),
              SizedBox(height: 10),
              _BudgetCategoryWidget(),
              SizedBox(height: 10),
              _BudgetAmountWidget(),
              SizedBox(height: 10),
              _BudgetPaymentTabsWidget(type: cubit.type),
              SizedBox(height: 10),
              _BudgetNotesWidget(),
              SizedBox(height: 10),
              _BudgetAddAttachmentWidget(),
              SizedBox(height: 10),
              _BudgetPaymentWidget(),
              SizedBox(height: 10),
              _BudgetPendingPaymentWidget(),
              SizedBox(height: 10),
              _BudgetSupplierWidget(),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

class _BudgetExpanseTitleWidget extends StatelessWidget {
  const _BudgetExpanseTitleWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();

    return InputTextWidget(
      controller: cubit.expenseTitle,
      hintText: context.strings.expenseTitle,
      prefixIcon: SvgPicture.asset(AppIcons.icTaskTitle),
      textInputAction: TextInputAction.next,
      validator: (value) {
        return context.validator.validateEmptyField(
          value,
          context.strings.erTitleEmpty,
        );
      },
    );
  }
}

class _BudgetCategoryWidget extends StatelessWidget {
  const _BudgetCategoryWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();

    return InputTextWidget(
      controller: cubit.category,
      hintText: context.strings.category,
      prefixIcon: SvgPicture.asset(AppIcons.icCategory),
      suffixIcon: Icon(Icons.chevron_right),
      textInputAction: TextInputAction.next,
      onTap: () => cubit.navigateToCategoryScreen(context),
    );
  }
}

class _BudgetAmountWidget extends StatelessWidget {
  const _BudgetAmountWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();

    return InputTextWidget(
      controller: cubit.budgetAmount,
      hintText: context.strings.budgetAmount,
      prefixIcon: SvgPicture.asset(AppIcons.icCurrencyEuro),
      textInputAction: TextInputAction.next,
      validator: (value) {
        return context.validator.validateEmptyField(
          value,
          context.strings.erTitleEmpty,
        );
      },
    );
  }
}

class _BudgetPaymentTabsWidget extends StatelessWidget {
  const _BudgetPaymentTabsWidget({required this.type});

  final ValueNotifier<PaymentType?> type;

  @override
  Widget build(BuildContext context) {
    final tabs = [
      context.strings.paid,
      context.strings.planned,
      context.strings.remaining,
    ];

    return ValueListenableBuilder(
      valueListenable: type,
      builder: (context, snapshot, _) {
        return BudgetTabWidget(
          selected: snapshot?.when(
            paid: () => context.strings.paid,
            planned: () => context.strings.planned,
            remaining: () => context.strings.remaining,
          ),
          tabs: tabs,
          validator: (value) => context.validator.validateEmptyField(
            value,
            context.strings.erPaymentTypeEmpty,
          ),
          onTabSelected: (value, index) {
            type.value = PaymentType.values[index];
          },
        );
      },
    );
  }
}

class _BudgetNotesWidget extends StatelessWidget {
  const _BudgetNotesWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();

    return InputTextWidget(
      controller: cubit.notes,
      hintText: context.strings.notes,
      prefixIcon: SvgPicture.asset(AppIcons.icNote),
      textInputAction: TextInputAction.next,
    );
  }
}

class _BudgetAddAttachmentWidget extends StatelessWidget {
  const _BudgetAddAttachmentWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();

    return AttachmentWidget(
      attachments: cubit.attachments,
      foregroundColor: Theme.of(context).primaryColorDark,
      onDelete: (String value, int index) {
        final items = [...cubit.attachments.value];
        cubit.attachments.value = items..removeAt(index);
      },
    );
  }
}

class _BudgetPaymentWidget extends StatelessWidget {
  const _BudgetPaymentWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();

    return Column(
      children: [
        Row(
          children: [
            Text(
              context.strings.payment,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: 4),
            Icon(
              Icons.info_outline,
              size: 16,
              color: Theme.of(context).primaryColor,
            ),
          ],
        ),
        SizedBox(height: 10),
        _BudgetPaymentList(),
        SizedBox(height: 10),
      ],
    );
  }
}

class _BudgetPaymentList extends StatelessWidget {
  const _BudgetPaymentList();

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Column(
        children: [
          SizedBox(
            height: 100,
            child: ListView.separated(
              physics: NeverScrollableScrollPhysics(),
              itemCount: 2,
              itemBuilder: (context, item) {
                return _BudgetPaymentItems();
              },
              separatorBuilder: (context, item) {
                return Divider(color: AppColors.cDivider, height: 1);
              },
            ),
          ),
          SizedBox(height: 10),

          GestureDetector(
            onTap: () {
              _showPaymentBottomSheetDialog(context);
            },
            child: Row(
              children: [
                Icon(
                  Icons.add_circle_outline,
                  color: AppColors.pinkPrimaryDark,
                ),
                SizedBox(width: 6),
                Text(
                  context.strings.addAttachment,
                  style: context.textStyles.textStyle12.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.pinkPrimaryDark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showPaymentBottomSheetDialog(BuildContext context) async {
    await showBottomSheetDialog<dynamic>(
      context,
      child: CreatePaymentWidget(isEdit: false),
    );
  }
}

class _BudgetPaymentItems extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
      child: Row(
        children: [
          SvgPicture.asset(AppIcons.icMoney),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '1st Payment',
                      style: context.textStyles.textStyle14.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    ColoredLabelWidget(
                      text: "Paid",
                      background: AppColors.pinkPrimarySwatch.shade500,
                      foreground: Colors.white,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '18 Nov 23 ',
                      style: context.textStyles.textStyle14.copyWith(
                        color: AppColors.cTextLight,
                      ),
                    ),
                    Text(
                      '500€',
                      style: context.textStyles.textStyle12.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),

          GestureDetector(
            onTap: () {
              _showPaymentBottomSheetDialog(context);
            },
            child: Icon(
              Icons.chevron_right,
              size: 20,
              color: AppColors.cTextLight,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showPaymentBottomSheetDialog(BuildContext context) async {
    await showBottomSheetDialog<dynamic>(
      context,
      child: CreatePaymentWidget(isEdit: true),
    );
  }
}

class _BudgetPendingPaymentWidget extends StatelessWidget {
  const _BudgetPendingPaymentWidget();
  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      padding: const EdgeInsets.all(12),
      background: AppColors.pinkPrimarySwatch.shade200,
      child: Row(
        children: [
          SvgPicture.asset(
            AppIcons.icBudgetActive,
            color: AppColors.pinkPrimarySwatch,
          ),
          const SizedBox(width: 10),
          Text('Pending Payment ', style: context.textStyles.textStyle12),
          Text(
            '1.500€',
            style: context.textStyles.textStyle12.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _BudgetSupplierWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      padding: const EdgeInsets.all(12),
      background: AppColors.pinkPrimarySwatch.shade200,
      child: Row(
        children: [
          SvgPicture.asset(
            AppIcons.icSupplierActive,
            color: AppColors.pinkPrimarySwatch,
          ),
          const SizedBox(width: 10),
          Text('Go to Supplier ', style: context.textStyles.textStyle12),

          Text(
            'Cinderella Dresses',
            style: context.textStyles.textStyle12.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.cBlueColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _BudgetBottomBarWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BottomContainerWidget(
      child: ButtonWidget(
        text: context.strings.save,
        onPressed: () {
          showCustomDialog(
            context,
            icon:AppIcons.icConfirmation,
            title: context.strings.confirmation,
            message:
                context.strings.confirmationPaymentMessage,
            actions: Row(
              children: [
                Expanded(
                  child: ButtonWidget.elevated(
                    text: context.strings.yes,
                    autoResize: false,
                    onPressed: () => context.pop(false),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ButtonWidget.outline(
                    text: context.strings.no,
                    autoResize: false,
                    onPressed: () => context.pop(true),
                  ),
                ),
              ],
            ),
          );
        },
        autoResize: false,
      ),
    );
  }
}
