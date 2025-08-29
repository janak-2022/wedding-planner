import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'subscriptions.freezed.dart';
part 'subscriptions.g.dart';

@freezed
abstract class Subscriptions with _$Subscriptions {
  const Subscriptions._();

  const factory Subscriptions({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String currency,
    @Default(SubscriptionDetail()) SubscriptionDetail details,
    @Default(false) bool isActive,
    @Default(0.0) double price,
    @JsonKey(name: 'productType', unknownEnumValue: ProductTypes.monthly)
    @Default(ProductTypes.monthly)
    ProductTypes product,
    DateTime? transactionDate,
  }) = _Subscriptions;

  factory Subscriptions.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionsFromJson(json);

  Currency getCurrency() => Currency.fromKey(currency);

  DateTime get startDate {
    return transactionDate ?? DateTime.now();
  }

  DateTime get endDate {
    return product.when(
      monthly: () => startDate.getMonthEndDate(),
      yearly: () => startDate.getYearEndDate(),
      lifetime: () => DateTime.now(),
    );
  }

  int get remainingDays => endDate.getRemainingDays();
}

@freezed
abstract class SubscriptionDetail with _$SubscriptionDetail {
  const SubscriptionDetail._();

  const factory SubscriptionDetail({
    @Default('') String header,
    @Default('') String title,
    @Default('') String subtitle,
    @Default([]) List<String> features,
    @Default('') String language,
  }) = _SubscriptionDetail;

  factory SubscriptionDetail.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionDetailFromJson(json);

  Language getLanguage() => Language.fromKey(language);
}
