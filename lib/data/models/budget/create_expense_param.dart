import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_expense_param.freezed.dart';
part 'create_expense_param.g.dart';

String? _emptyToNull(String? value) {
  return (value == null || value.isEmpty) ? null : value;
}

int? _toLength(List<String>? values) => values?.length;

@freezed
abstract class CreateExpenseParam with _$CreateExpenseParam {
  const CreateExpenseParam._();

  const factory CreateExpenseParam({
    @JsonKey(includeFromJson: false, includeToJson: false) String? id,
    @Default('') String title,
    @JsonKey(toJson: _emptyToNull) String? category,
    @Default('') String status,
    @Default(0) int budgetAllocated,
    @JsonKey(toJson: _emptyToNull) String? notes,
    @JsonKey(toJson: _toLength) List<String>? attachments,
    @JsonKey(toJson: _toLength) List<String>? documents,
    @Default([]) List<PaymentParam>? payments,
    @JsonKey(toJson: _emptyToNull) String? supplier,
  }) = _CreateExpenseParam;

  factory CreateExpenseParam.fromJson(Map<String, dynamic> json) =>
      _$CreateExpenseParamFromJson(json);

}

@freezed
abstract class PaymentParam with _$PaymentParam {
  const PaymentParam._();

  const factory PaymentParam({
    @JsonKey(includeIfNull: false) String? id,
    @Default('') String title,
    @Default(0) int amount,
    PaymentStatus? status,
    @JsonKey(toJson: _dateToString) DateTime? dueDate,
    @JsonKey(toJson: _dateToString) DateTime? paidDate,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(false)
    bool deleted,
  }) = _PaymentParamm;

  factory PaymentParam.fromJson(Map<String, dynamic> json) =>
      _$PaymentParamFromJson(json);

  Payment toPayment() => Payment(
    id: id ?? '',
    title: title,
    amount: amount,
    status: status,
    dueDate: dueDate,
    paidDate: paidDate,
  );
}

String? _dateToString(DateTime? value) => value?.toIso8601String();
