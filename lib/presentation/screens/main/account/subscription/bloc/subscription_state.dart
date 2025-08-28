part of 'subscription_cubit.dart';

@freezed
class SubscriptionState with _$SubscriptionState {
  const factory SubscriptionState.initial() = _Initial;

  const factory SubscriptionState.loading() = _Loadin;

  const factory SubscriptionState.success(List<Subscriptions> items) = _Success;

  const factory SubscriptionState.failed(String message) = _Failed;
}
