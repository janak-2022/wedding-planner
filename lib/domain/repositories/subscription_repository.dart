import 'package:perfect_wedding_planner/index.dart';

abstract interface class SubscriptionRepository {
  const SubscriptionRepository();

  ResultFuture<List<Subscriptions>> getSubscriptions();
}
