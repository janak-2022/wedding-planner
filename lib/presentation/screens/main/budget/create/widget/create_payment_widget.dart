import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreatePaymentWidget extends StatefulWidget {
  const CreatePaymentWidget({super.key, this.payment, this.status});

  final PaymentParam? payment;
  final BudgetStatus? status;

  @override
  State<CreatePaymentWidget> createState() => _CreatePaymentWidgetState();
}

class _CreatePaymentWidgetState extends State<CreatePaymentWidget> {
  final formKey = GlobalKey<FormState>();

  final title = TextEditingController();
  final amount = TextEditingController();
  final dueDate = ValueNotifier<DateTime?>(null);
  final paymentType = ValueNotifier<PaymentStatus?>(null);
  final paymentDate = ValueNotifier<DateTime>(DateTime.now());

  @override
  void initState() {
    super.initState();
    title.text = widget.payment?.title ?? '';
    amount.text = widget.payment?.amount.toString() ?? '';
    dueDate.value = widget.payment?.dueDate;
    paymentType.value = widget.payment?.status;
    paymentDate.value = widget.payment?.paidDate ?? DateTime.now();
  }

  @override
  void dispose() {
    title.dispose();
    amount.dispose();
    dueDate.dispose();
    paymentType.dispose();
    paymentDate.dispose();
    super.dispose();
  }

  Future<void> _onSavePayment(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      final id = DateTime.now().millisecondsSinceEpoch.toString();

      final data = (widget.payment ?? PaymentParam(id: id)).copyWith(
        title: title.text.trim(),
        amount: int.tryParse(amount.text.trim()) ?? 0,
        dueDate: dueDate.value,
        status: paymentType.value,
        paidDate: paymentType.value == PaymentStatus.paid ? paymentDate.value : null,
      );

      context.pop(data);
    }
  }

  Future<void> _onDeletePayment(BuildContext context) async {
    final result = await showDeleteConfirmationDialog(
      context,
      message: context.strings.paymentDeleteConfirmation,
    );
    if (result ?? false) {
      context.pop(widget.payment?.copyWith(deleted: true));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.payment != null ? context.strings.editPayment : context.strings.addPayment,
              style: context.textStyles.textStyle22.copyWith(fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 16),
            InputTextWidget(
              controller: title,
              hintText: context.strings.title,
              prefixIcon: SvgPicture.asset(AppIcons.icTaskTitle),
              textInputAction: TextInputAction.next,
              keyboardType: TextInputType.text,
              textCapitalization: TextCapitalization.words,
              inputFormatters: [CapitalizeWordsFormatter()],
              validator: (value) {
                return context.validator.validateEmptyField(value, context.strings.erTitleEmpty);
              },
            ),
            SizedBox(height: 10),
            InputTextWidget(
              controller: amount,
              hintText: context.strings.paymentAmount,
              prefixIcon: CurrencyIconWidget(),
              textInputAction: TextInputAction.next,
              keyboardType: TextInputType.number,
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
                      context.validator.validateEmptyField(value, context.strings.erDueDateEmpty),
                  onDateChange: (value) => dueDate.value = value,
                );
              },
            ),
            SizedBox(height: 10),
            ValueListenableBuilder(
              valueListenable: paymentType,
              builder: (context, snapshot, child) {
                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: ButtonWidget(
                            text: context.strings.pending,
                            onPressed: () => paymentType.value = PaymentStatus.pending,
                            autoResize: false,
                            type: snapshot == PaymentStatus.pending
                                ? ButtonType.elevated
                                : ButtonType.outline,
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: ButtonWidget(
                            text: context.strings.paid,
                            onPressed: () {
                              if (widget.status == BudgetStatus.planning) {
                                context.strings.erPlanningPaymentStatus.showToast();
                              } else {
                                paymentType.value = PaymentStatus.paid;
                              }
                            },
                            autoResize: false,
                            type: snapshot == PaymentStatus.paid
                                ? ButtonType.elevated
                                : ButtonType.outline,
                          ),
                        ),
                      ],
                    ),
                    snapshot == PaymentStatus.paid
                        ? Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: child ?? SizedBox.shrink(),
                          )
                        : SizedBox.shrink(),
                  ],
                );
              },
              child: ValueListenableBuilder(
                valueListenable: paymentDate,
                builder: (context, snapshot, _) {
                  return DatePickerWidget(
                    hintText: context.strings.paymentDate,
                    selected: snapshot,
                    enablePastDates: true,
                    validator: (value) => context.validator.validateEmptyField(
                      value,
                      context.strings.erPaymentDateEmpty,
                    ),
                    onDateChange: (value) => paymentDate.value = value,
                  );
                },
              ),
            ),
            Spacer(),
            ButtonWidget.elevated(
              text: context.strings.save,
              onPressed: () => _onSavePayment(context),
              autoResize: false,
            ),
            ...widget.payment != null
                ? [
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
                      onPressed: () => _onDeletePayment(context),
                    ),
                  ]
                : [],
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
