import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum PaymentType {
  @JsonValue('paid')
  paid,
  @JsonValue('planned')
  planned,
  @JsonValue('remaining')
  remaining;

  T when<T>({
    required T Function() paid,
    required T Function() planned,
    required T Function() remaining,
  }) {
    switch (this) {
      case PaymentType.paid:
        return paid();
      case PaymentType.planned:
        return planned();
      case PaymentType.remaining:
        return remaining();
    }
  }
}
