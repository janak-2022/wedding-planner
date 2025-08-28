import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class SubscriptionRepositoryImpl implements SubscriptionRepository {
  final SubscriptionDataSource _dataSource;

  SubscriptionRepositoryImpl(this._dataSource);

  @override
  ResultFuture<List<Subscriptions>> getSubscriptions() async {
    try {
      final result = await _dataSource.getSubscriptions();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}
