import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'payment_status.g.dart';

@JsonEnum(alwaysCreate: true)
enum PaymentStatus {
  @JsonValue('paid')
  paid,
  @JsonValue('pending')
  pending;

  static PaymentStatus? fromString(String value) {
    return PaymentStatus.values.firstWhere((e) {
      return _$PaymentStatusEnumMap[e] == value;
    });
  }

  String toJson() => _$PaymentStatusEnumMap[this]!;

  String localizedValue(BuildContext context) {
    switch (this) {
      case PaymentStatus.paid:
        return context.strings.paid;
      case PaymentStatus.pending:
        return context.strings.pending;
    }
  }

  T when<T>({
    required T Function() paid,
    required T Function() pending,
  }) {
    switch (this) {
      case PaymentStatus.paid:
        return paid();
      case PaymentStatus.pending:
        return pending();
    }
  }
}
