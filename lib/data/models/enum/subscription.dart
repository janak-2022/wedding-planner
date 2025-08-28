import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription.g.dart';

@JsonEnum(alwaysCreate: true)
enum SubscriptionType {
  @JsonValue('monthly')
  monthly,
  @JsonValue('yearly')
  yearly,
  @JsonValue('lifetime')
  lifetime;

  static SubscriptionType? fromString(String value) {
    return SubscriptionType.values.firstWhere((e) {
      return _$SubscriptionTypeEnumMap[e] == value;
    });
  }

  String toJson() => _$SubscriptionTypeEnumMap[this]!;

  T when<T>({
    required T Function() monthly,
    required T Function() yearly,
    required T Function() lifetime,
  }) {
    switch (this) {
      case SubscriptionType.monthly:
        return monthly();
      case SubscriptionType.yearly:
        return yearly();
      case SubscriptionType.lifetime:
        return lifetime();
    }
  }
}
