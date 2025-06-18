import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'task_priority.g.dart';

@JsonEnum(alwaysCreate: true)
enum TaskPriority {
  @JsonValue('low')
  low,
  @JsonValue('medium')
  medium,
  @JsonValue('high')
  high;

  static TaskPriority? fromString(String value) {
    if (value.isNotEmpty) {
      return TaskPriority.values.firstWhere((e) {
        return _$TaskPriorityEnumMap[e] == value;
      });
    }
    return null;
  }

  String toJson() => _$TaskPriorityEnumMap[this]!;

  String localizedValue(BuildContext context) {
    switch (this) {
      case TaskPriority.low:
        return context.strings.low;
      case TaskPriority.medium:
        return context.strings.medium;
      case TaskPriority.high:
        return context.strings.high;
    }
  }

  T when<T>({
    required T Function() low,
    required T Function() medium,
    required T Function() high,
  }) {
    switch (this) {
      case TaskPriority.low:
        return low();
      case TaskPriority.medium:
        return medium();
      case TaskPriority.high:
        return high();
    }
  }

  T whenOr<T>({
    T Function()? low,
    T Function()? medium,
    T Function()? high,
    required T Function() orElse,
  }) {
    switch (this) {
      case TaskPriority.low:
        return low?.call() ?? orElse();
      case TaskPriority.medium:
        return medium?.call() ?? orElse();
      case TaskPriority.high:
        return high?.call() ?? orElse();
    }
  }
}
