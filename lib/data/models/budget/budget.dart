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
    @Default(0) double budgetAllocated,
    @Default(0) double totalPaid,
    @Default(0) double totalPayment,
    @Default(0) double totalPending,
    BudgetStatus? status,
    Category? category,
    @Default([]) List<String> attachments,
    @Default('') String notes,
    @JsonKey(fromJson: _fromJson) @Default([]) List<Payment> payments,
    DateTime? date,
    Wedding? wedding,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(false)
    bool selected,
  }) = _Budget;

  factory Budget.fromJson(Map<String, dynamic> json) => _$BudgetFromJson(json);
}

List<Payment> _fromJson(dynamic value) {
  if (value is! List) return [];
  return value
      .whereType<Map<String, dynamic>>()
      .map((e) => Payment.fromJson(e))
      .toList();
}

@freezed
abstract class Payment with _$Payment {
  const Payment._();

  const factory Payment({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String title,
    DateTime? dueDate,
    DateTime? paidDate,
    @Default(0) double amount,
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
