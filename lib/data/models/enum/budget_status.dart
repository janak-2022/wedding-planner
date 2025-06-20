import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'budget_status.g.dart';

@JsonEnum(alwaysCreate: true)
enum BudgetStatus {
  @JsonValue('planning')
  planning,
  @JsonValue('booked')
  booked,
  @JsonValue('paid')
  paid;

  static BudgetStatus? fromString(String value) {
    return BudgetStatus.values.firstWhere((e) {
      return _$BudgetStatusEnumMap[e] == value;
    });
  }

  String toJson() => _$BudgetStatusEnumMap[this]!;

  String localizedValue(BuildContext context) {
    switch (this) {
      case BudgetStatus.paid:
        return context.strings.paid;
      case BudgetStatus.booked:
        return context.strings.booked;
      case BudgetStatus.planning:
        return context.strings.planning;
    }
  }

  T when<T>({
    required T Function() paid,
    required T Function() booked,
    required T Function() planning,
  }) {
    switch (this) {
      case BudgetStatus.paid:
        return paid();
      case BudgetStatus.booked:
        return booked();
      case BudgetStatus.planning:
        return planning();
    }
  }
}
