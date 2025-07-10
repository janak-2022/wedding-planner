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
      if (paymentType.value != null) {
        final id = DateTime.now().millisecondsSinceEpoch.toString();

        final data = (widget.payment ?? PaymentParam(id: id)).copyWith(
          title: title.text.trim(),
          amount: int.tryParse(amount.text.trim()) ?? 0,
          dueDate: dueDate.value ?? paymentDate.value,
          status: paymentType.value,
          paidDate: paymentType.value == PaymentStatus.paid
              ? paymentDate.value
              : null,
        );

        context.pop(data);
      } else {
        context.strings.erPaymentTypeInvalid.showToast();
      }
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
              widget.payment != null
                  ? context.strings.editPayment
                  : context.strings.addPayment,
              style: context.textStyles.textStyle22.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 16),
            InputTextWidget(
              controller: title,
              hintText: context.strings.title,
              prefixIcon: SvgPicture.asset(AppIcons.icTaskTitle),
              textInputAction: TextInputAction.next,
              keyboardType: TextInputType.text,
              autoValidateMode: AutovalidateMode.onUserInteraction,
              textCapitalization: TextCapitalization.words,
              inputFormatters: [CapitalizeWordsFormatter()],
              validator: (value) {
                return context.validator.validateEmptyField(
                  value,
                  context.strings.erTitleEmpty,
                );
              },
            ),
            SizedBox(height: 10),
            InputTextWidget(
              controller: amount,
              hintText: context.strings.paymentAmount,
              prefixIcon: CurrencyIconWidget(),
              autoValidateMode: AutovalidateMode.onUserInteraction,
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
              valueListenable: paymentType,
              builder: (context, snapshot, _) {
                return Column(
                  children: [
                    _PaymentButtonsWidget(
                      status: widget.status,
                      paymentType: snapshot,
                      onSelect: (value) => paymentType.value = value,
                    ),
                    _DateWidget(
                      status: snapshot,
                      dueDate: dueDate,
                      paymentDate: paymentDate,
                    ),
                  ],
                );
              },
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
                    DeleteButtonWidget(
                      name: context.strings.deleteInstalment,
                      onTap: () => _onDeletePayment(context),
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

class _PaymentButtonsWidget extends StatelessWidget {
  const _PaymentButtonsWidget({
    this.status,
    this.paymentType,
    required this.onSelect,
  });

  final BudgetStatus? status;
  final PaymentStatus? paymentType;
  final void Function(PaymentStatus status) onSelect;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: ButtonWidget(
            text: context.strings.pending,
            onPressed: () => onSelect.call(PaymentStatus.pending),
            autoResize: false,
            type: paymentType == PaymentStatus.pending
                ? ButtonType.elevated
                : ButtonType.outline,
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: ButtonWidget(
            text: context.strings.paid,
            onPressed: () {
              if (status == BudgetStatus.planning) {
                context.strings.erPlanningPaymentStatus.showToast();
              } else {
                onSelect.call(PaymentStatus.paid);
              }
            },
            autoResize: false,
            type: paymentType == PaymentStatus.paid
                ? ButtonType.elevated
                : ButtonType.outline,
          ),
        ),
      ],
    );
  }
}

class _DateWidget extends StatelessWidget {
  const _DateWidget({
    this.status,
    required this.dueDate,
    required this.paymentDate,
  });

  final PaymentStatus? status;
  final ValueNotifier<DateTime?> dueDate;
  final ValueNotifier<DateTime?> paymentDate;

  @override
  Widget build(BuildContext context) {
    if (status == PaymentStatus.pending) {
      return Padding(
        padding: const EdgeInsets.only(top: 10),
        child: ValueListenableBuilder(
          valueListenable: dueDate,
          builder: (context, snapshot, _) {
            return DatePickerWidget(
              hintText: context.strings.dueDate,
              selected: snapshot,
              enablePastDates: true,
              validator: (value) => context.validator.validateEmptyField(
                value,
                context.strings.erDueDateEmpty,
              ),
              onDateChange: (value) => dueDate.value = value,
            );
          },
        ),
      );
    } else if (status == PaymentStatus.paid) {
      return Padding(
        padding: const EdgeInsets.only(top: 10),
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
      );
    }
    return SizedBox.shrink();
  }
}
