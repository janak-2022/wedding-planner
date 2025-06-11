import 'package:freezed_annotation/freezed_annotation.dart';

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
    return TaskPriority.values.firstWhere((e) {
      return _$TaskPriorityEnumMap[e] == value;
    });
  }

  String toJson() => _$TaskPriorityEnumMap[this]!;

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
}
