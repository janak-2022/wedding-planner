import 'dart:async';

import 'package:perfect_wedding_planner/index.dart';

abstract interface class SubscriptionDataSource {
  const SubscriptionDataSource();

  Future<List<Subscriptions>> getSubscriptions();
}

class SubscriptionDataSourceImpl implements SubscriptionDataSource {
  SubscriptionDataSourceImpl(this._networkInfo, this._apis);

  final NetworkInfo _networkInfo;
  final SubscriptionService _apis;

  @override
  Future<List<Subscriptions>> getSubscriptions() async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getSubscriptions();
      });

      return response.data?.docs ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}
