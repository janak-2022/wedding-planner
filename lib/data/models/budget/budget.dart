import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'budget.freezed.dart';
part 'budget.g.dart';

@freezed
abstract class Budget with _$Budget {
  const Budget._();

  const factory Budget({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String title,
    @Default(0) int budgetAllocated,
    @Default(0) int totalPaid,
    @Default(0) int totalPending,
    @Default(0) int totalUtilized,
    @JsonKey(unknownEnumValue: BudgetStatus.planning)
    @Default(BudgetStatus.planning)
    BudgetStatus status,
    Category? category,
    @Default([]) List<String> attachments,
    @Default('') String notes,
    @Default([]) List<Payment> payments,
    Payment? payment,
    DateTime? date,
    Wedding? wedding,
    Supplier? supplier,
    @Default(false) bool isOverdue,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(false)
    bool selected,
  }) = _Budget;

  factory Budget.fromJson(Map<String, dynamic> json) => _$BudgetFromJson(json);

  int get total => totalPaid + totalPending + budgetAllocated;

  int get budgetRemaining {
    final utilized = payments.fold((0), (sum, e) => sum + e.amount);
    return budgetAllocated - utilized;
  }

  CreateExpenseParam toParams() {
    final attachments = this.attachments
        .where((e) => e.isLocalFile)
        .map((e) => e)
        .toList();

    final payments = this.payments.map((e) => e.toPaymentParams()).toList();

    return CreateExpenseParam(
      id: id,
      title: title,
      budgetAllocated: budgetAllocated,
      category: category?.id,
      notes: notes,
      status: status.name,
      attachments: attachments.isNotEmpty ? attachments : null,
      payments: payments.isNotEmpty ? payments : null,
    );
  }

  List<PaymentParam> get paymentParams =>
      payments.map((e) => e.toPaymentParams()).toList();
}

@freezed
abstract class Payment with _$Payment {
  const Payment._();

  const factory Payment({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String title,
    DateTime? dueDate,
    DateTime? paidDate,
    @Default(0) int amount,
    PaymentStatus? status,
  }) = _Payment;

  factory Payment.fromJson(Map<String, dynamic> json) =>
      _$PaymentFromJson(json);

  PaymentParam toPaymentParams() => PaymentParam(
    id: id,
    title: title,
    amount: amount,
    status: status,
    dueDate: dueDate,
    paidDate: paidDate,
  );
}
