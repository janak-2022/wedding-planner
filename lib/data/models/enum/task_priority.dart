import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum TaskPriority {
  @JsonValue('low')
  low,
  @JsonValue('medium')
  medium,
  @JsonValue('high')
  high;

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