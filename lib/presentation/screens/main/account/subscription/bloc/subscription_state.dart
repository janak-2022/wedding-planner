part of 'subscription_cubit.dart';

@freezed
class SubscriptionState with _$SubscriptionState {
  const factory SubscriptionState.initial() = _Initial;

  const factory SubscriptionState.loading() = _Loading;

  const factory SubscriptionState.success(List<Subscriptions> items) = _Success;

  const factory SubscriptionState.failed(String message) = _Failed;
}

extension SubscriptionStateX on SubscriptionState {
  List<Subscriptions> get items => maybeWhen(
    success: (items) => items,
    orElse: () => [],
  );

  Subscriptions? getSubscription(String id) {
    return items.firstWhereOrNull((e) => e.product.id == id);
  }
}
