import 'package:flutter/material.dart';

class SnackBarHelper {
  SnackBarHelper._();

  static final SnackBarHelper instance = SnackBarHelper._();

  final _snackBarKey = GlobalKey<ScaffoldMessengerState>();

  GlobalKey<ScaffoldMessengerState> get key => _snackBarKey;

  void show(String message, {SnackBarAction? action, Duration? duration, bool error = false}) {
    final messenger = _snackBarKey.currentState;

    if (messenger != null) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(message),
            duration: duration ?? const Duration(seconds: 3),
            action: action,
            backgroundColor: error ? Colors.red : Colors.black87,
          ),
        );
    }
  }

  void showError(String message) {
    show(
      message,
      error: true,
      duration: const Duration(seconds: 4),
      action: SnackBarAction(label: 'DISMISS', onPressed: () {}),
    );
  }
}
