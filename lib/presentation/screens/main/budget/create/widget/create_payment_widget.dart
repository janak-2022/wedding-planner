import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreatePaymentWidget extends StatelessWidget {
  const CreatePaymentWidget({super.key, bool? isEdit});

  final bool isEdit = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10),
                  Text(
                    isEdit
                        ? context.strings.editPayment
                        : context.strings.addPayment,
                    style: context.textStyles.textStyle22.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 10),
                  _BudgetTitleWidget(),
                  SizedBox(height: 10),
                  _BudgetAmountWidget(),
                  SizedBox(height: 10),
                  _BudgetDueDateWidget(),
                  SizedBox(height: 10),
                  _BudgetPaymentButtonWidget(),
                  SizedBox(height: 10),
                  _BudgetPaymentDateWidget(),
                  SizedBox(height: 30),
                ],
              ),
            ),
          ),
          _budgetBottomButtonWidget(),
        ],
      ),
    );
  }
}

class _BudgetTitleWidget extends StatelessWidget {
  const _BudgetTitleWidget();

  @override
  Widget build(BuildContext context) {
    return InputTextWidget(
      controller: TextEditingController(),
      hintText: context.strings.title,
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

class _BudgetAmountWidget extends StatelessWidget {
  const _BudgetAmountWidget();

  @override
  Widget build(BuildContext context) {
    return InputTextWidget(
      controller: TextEditingController(),
      hintText: context.strings.paymentAmount,
      prefixIcon: SvgPicture.asset(AppIcons.icCurrencyEuro),
      textInputAction: TextInputAction.next,
      validator: (value) {
        return context.validator.validateEmptyField(
          value,
          context.strings.erPaymentAmountEmpty,
        );
      },
    );
  }
}

class _BudgetDueDateWidget extends StatelessWidget {
  const _BudgetDueDateWidget();

  @override
  Widget build(BuildContext context) {
    return InputTextWidget(
      controller: TextEditingController(),
      hintText: context.strings.dueDate,
      prefixIcon: SvgPicture.asset(AppIcons.icCalendar),
      textInputAction: TextInputAction.next,
      validator: (value) {
        return context.validator.validateEmptyField(
          value,
          context.strings.erDueDateEmpty,
        );
      },
    );
  }
}

class _BudgetPaymentDateWidget extends StatelessWidget {
  const _BudgetPaymentDateWidget();

  @override
  Widget build(BuildContext context) {
    return InputTextWidget(
      controller: TextEditingController(),
      hintText: context.strings.paymentDueDate,
      prefixIcon: SvgPicture.asset(AppIcons.icCalendar),
      textInputAction: TextInputAction.next,
      validator: (value) {
        return context.validator.validateEmptyField(
          value,
          context.strings.erPaymentDueDateEmpty,
        );
      },
    );
  }
}

class _BudgetPaymentButtonWidget extends StatelessWidget {
  const _BudgetPaymentButtonWidget();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: ButtonWidget(
            text: context.strings.pending,
            onPressed: () {},
            autoResize: false,
            type: ButtonType.outline,
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: ButtonWidget(
            text: context.strings.paid,
            onPressed: () {},
            autoResize: false,
          ),
        ),
      ],
    );
  }
}

class _budgetBottomButtonWidget extends StatelessWidget {
  const _budgetBottomButtonWidget();

  @override
  Widget build(BuildContext context) {
    return BottomContainerWidget(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          ButtonWidget(
            text: context.strings.save,
            onPressed: () async {},
            autoResize: false,
          ),

          SizedBox(height: 20),
          TextButton.icon(
            label: Text(context.strings.deleteInstalment),
            icon: SvgPicture.asset(
              AppIcons.icDelete,
              width: 18,
              height: 18,
              colorFilter: ColorFilter.mode(AppColors.cRed, BlendMode.srcIn),
            ),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.cRed,
              textStyle: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w500,
                height: 1.5,
              ),
              iconColor: AppColors.cRed,
            ),
            onPressed: () async {
              await showDeleteConfirmationDialog(
                context,
                message: context.strings.paymentDeleteConfirmation,
              );
            },
          ),
        ],
      ),
    );
  }
}
