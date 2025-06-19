import 'dart:async';

import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class RouterState {
  final String routePath;
  final FireBaseData? message;

  const RouterState({this.routePath = '', this.message});
}

class RouterStateNotifier extends ChangeNotifier {
  RouterState _state = const RouterState();

  RouterState get state => _state;

  final _controller = StreamController<RouterState>.broadcast();

  Stream<RouterState> get stream => _controller.stream;

  void updateRoutePath(String routePath, {FireBaseData? message}) {
    _state = RouterState(routePath: routePath, message: message);
    _controller.add(_state);
    notifyListeners();
  }

  void resetRoutePath() {
    _state = const RouterState();
    _controller.add(_state);
    notifyListeners();
  }

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }
}
