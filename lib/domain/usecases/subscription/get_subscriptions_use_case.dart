import 'package:perfect_wedding_planner/index.dart';

class GetSubscriptionsUseCase
    extends UseCaseWithoutParams<List<Subscriptions>> {
  const GetSubscriptionsUseCase(this._repository);

  final SubscriptionRepository _repository;

  @override
  ResultFuture<List<Subscriptions>> call() => _repository.getSubscriptions();
}
