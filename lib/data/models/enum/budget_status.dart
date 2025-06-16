import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'budget_status.g.dart';

@JsonEnum(alwaysCreate: true)
enum BudgetStatus {
  @JsonValue('paid')
  paid,
  @JsonValue('booked')
  booked,
  @JsonValue('planning')
  planning;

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
        return context.strings.planned;
      case BudgetStatus.planning:
        return context.strings.remaining;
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
      case BudgetStatus.planning:
        return planning();
      case BudgetStatus.booked:
        return planning();
    }
  }
}
