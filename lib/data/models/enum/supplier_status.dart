import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'supplier_status.g.dart';

@JsonEnum(alwaysCreate: true)
enum SupplierStatus {
  @JsonValue('identified')
  identified,
  @JsonValue('requested')
  requested,
  @JsonValue('rejected')
  rejected,
  @JsonValue('booked')
  booked;

  static SupplierStatus? fromString(String value) {
    return SupplierStatus.values.firstWhere((e) {
      return _$SupplierStatusEnumMap[e] == value;
    });
  }

  String toJson() => _$SupplierStatusEnumMap[this]!;

  String localizedValue(BuildContext context) {
    switch (this) {
      case SupplierStatus.identified:
        return context.strings.identified;
      case SupplierStatus.requested:
        return context.strings.requested;
      case SupplierStatus.rejected:
        return context.strings.rejected;
      case SupplierStatus.booked:
        return context.strings.booked;
    }
  }
}
