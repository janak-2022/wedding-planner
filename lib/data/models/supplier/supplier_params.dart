import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/data/index.dart';

part 'supplier_params.freezed.dart';
part 'supplier_params.g.dart';

String? _emptyToNull(String? value) {
  return (value == null || value.isEmpty) ? null : value;
}

int? _toLength(List<String>? values) => values?.length;

@freezed
abstract class SupplierParams with _$SupplierParams {
  const SupplierParams._();

  const factory SupplierParams({
    @JsonKey(includeFromJson: false, includeToJson: false) String? id,
    @Default('') String name,
    @JsonKey(toJson: _emptyToNull) String? category,
    @Default('') String status,
    @Default(0) int amount,
    @JsonKey(toJson: _emptyToNull) String? notes,
    @JsonKey(toJson: _toLength) List<String>? attachments,
    @Default([]) List<PaymentParam>? payments,
  }) = _SupplierParams;

  factory SupplierParams.fromJson(Map<String, dynamic> json) =>
      _$SupplierParamsFromJson(json);
}