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
    for (final stream in streams) {
      final subscription = stream.asBroadcastStream().listen(
        _onEvent,
        onError: _onError,
        onDone: _onDone,
      );
      subscriptions.add(subscription);
    }
  }

  late final List<StreamSubscription<dynamic>> subscriptions;

  void _onEvent(dynamic event) {
    logger.info('GoRouterRefreshStream: Stream event received');
    notifyListeners();
  }

  void _onError(Object error, StackTrace stackTrace) {
    logger.severe(
      'GoRouterRefreshStream: Stream error: $error',
      error,
      stackTrace,
    );
    notifyListeners(); // Notify on error to trigger redirect
  }

  void _onDone() {
    logger.info('GoRouterRefreshStream: Stream done');
    notifyListeners(); // Notify when stream is done
  }

  @override
  void dispose() {
    try {
      for (final subscription in subscriptions) {
        subscription.cancel();
      }
    } catch (e, stackTrace) {
      logger.severe('Error disposing GoRouterRefreshStream: $e', e, stackTrace);
    }
    super.dispose();
  }
}
