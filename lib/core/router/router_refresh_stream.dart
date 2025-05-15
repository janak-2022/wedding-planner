import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:perfect_wedding_planner/index.dart';

class RouterRefreshStream<T> extends ChangeNotifier {
  RouterRefreshStream(Stream<T> stream) {
    notifyListeners();
    _subscription = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<T> _subscription;

  @override
  void dispose() {
    try {
      _subscription.cancel();
    } catch (e) {
      logger.severe('Error disposing RouterRefreshStream: $e');
    }
    super.dispose();
  }
}

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(List<Stream<dynamic>> streams) {
    subscriptions = [];
    for (final e in streams) {
      final s = e.asBroadcastStream().listen(_tt);
      subscriptions.add(s);
    }
    notifyListeners();
  }

  late final List<StreamSubscription<dynamic>> subscriptions;

  @override
  void dispose() {
    try {
      for (final e in subscriptions) {
        e.cancel();
      }
    } catch (e) {
      logger.severe('Error disposing RouterRefreshStream: $e');
    }
    super.dispose();
  }

  void _tt(event) => notifyListeners();
}
