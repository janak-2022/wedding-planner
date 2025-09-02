import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription.g.dart';

@JsonEnum(alwaysCreate: true)
enum ProductTypes {
  @JsonValue('de_perfect_weddingplanner_monthly')
  monthly,
  @JsonValue('de_perfect_weddingplanner_yearly')
  yearly,
  @JsonValue('de_perfect_weddingplanner_non_renewals')
  lifetime;

  String get id => _$ProductTypesEnumMap[this]!;

  static Set<String> get ids => {for (final e in values) e.id};

  static ProductTypes? fromString(String value) {
    return ProductTypes.values.firstWhere((e) {
      return _$ProductTypesEnumMap[e] == value;
    });
  }

  T when<T>({
    required T Function() monthly,
    required T Function() yearly,
    required T Function() lifetime,
  }) {
    switch (this) {
      case ProductTypes.monthly:
        return monthly();
      case ProductTypes.yearly:
        return yearly();
      case ProductTypes.lifetime:
        return lifetime();
    }
  }
}
