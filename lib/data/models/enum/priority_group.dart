import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum PriorityGroup {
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
      case PriorityGroup.low:
        return low();
      case PriorityGroup.medium:
        return medium();
      case PriorityGroup.high:
        return high();
    }
  }
}