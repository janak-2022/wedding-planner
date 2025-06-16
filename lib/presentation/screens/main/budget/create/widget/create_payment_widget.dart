import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreatePaymentWidget extends StatefulWidget {
  const CreatePaymentWidget({super.key, this.payment});

  final PaymentParam? payment;

  @override
  State<CreatePaymentWidget> createState() => _CreatePaymentWidgetState();
}

class _CreatePaymentWidgetState extends State<CreatePaymentWidget> {
  final formKey = GlobalKey<FormState>();

  final title = TextEditingController();
  final paymentAmount = TextEditingController();
  final dueDate = ValueNotifier<DateTime?>(null);
  final paymentDate = ValueNotifier<DateTime?>(null);

  @override
  void initState() {
    super.initState();
    title.text = widget.payment?.title ?? '';
    paymentAmount.text = widget.payment?.amount.toString() ?? '';
    dueDate.value = widget.payment?.dueDate;
  }

  @override
  void dispose() {
    title.dispose();
    paymentAmount.dispose();
    dueDate.dispose();
    paymentDate.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();

    return Container(
      width: double.infinity,
      child: ValueListenableBuilder(
        valueListenable: cubit.isLoading,
        builder: (context, snapshot, child) {
          return Column(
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
                        widget.payment != null
                            ? context.strings.editPayment
                            : context.strings.addPayment,
                        style: context.textStyles.textStyle22.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 10),
                      InputTextWidget(
                        controller: title,
                        hintText: context.strings.title,
                        prefixIcon: SvgPicture.asset(AppIcons.icTaskTitle),
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          return context.validator.validateEmptyField(
                            value,
                            context.strings.erTitleEmpty,
                          );
                        },
                      ),
                      SizedBox(height: 10),
                      InputTextWidget(
                        controller: paymentAmount,
                        hintText: context.strings.paymentAmount,
                        prefixIcon: SvgPicture.asset(AppIcons.icCurrencyEuro),
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          return context.validator.validateEmptyField(
                            value,
                            context.strings.erPaymentAmountEmpty,
                          );
                        },
                      ),
                      SizedBox(height: 10),
                      ValueListenableBuilder(
                        valueListenable: dueDate,
                        builder: (context, snapshot, _) {
                          return DatePickerWidget(
                            hintText: context.strings.dueDate,
                            selected: snapshot,
                            enablePastDates: true,
                            validator: (value) =>
                                context.validator.validateEmptyField(
                                  value,
                                  context.strings.erTaskDueDateEmpty,
                                ),
                            onDateChange: (value) => dueDate.value = value,
                          );
                        },
                      ),
                      SizedBox(height: 10),
                      _BudgetPaymentButtonWidget(),
                      SizedBox(height: 10),
                      ValueListenableBuilder(
                        valueListenable: paymentDate,
                        builder: (context, snapshot, _) {
                          return DatePickerWidget(
                            hintText: context.strings.paymentDueDate,
                            selected: snapshot,
                            enablePastDates: true,
                            validator: (value) =>
                                context.validator.validateEmptyField(
                                  value,
                                  context.strings.erTaskDueDateEmpty,
                                ),
                            onDateChange: (value) => paymentDate.value = value,
                          );
                        },
                      ),
                      SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
              BottomContainerWidget(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ButtonWidget(
                      text: context.strings.save,
                      state: snapshot
                          ? ButtonState.loading
                          : ButtonState.enable,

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
                        colorFilter: ColorFilter.mode(
                          AppColors.cRed,
                          BlendMode.srcIn,
                        ),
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
              ),
            ],
          );
        },
      ),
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
