import 'dart:async';

import 'package:flutter/foundation.dart';

class CountdownTimer {
  final int initialSeconds;
  final ValueNotifier<Duration> remainingTime;
  Timer? _timer;

  CountdownTimer({this.initialSeconds = 30})
    : remainingTime = ValueNotifier(Duration(seconds: initialSeconds));

  void start() {
    remainingTime.value = Duration(seconds: initialSeconds);
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (remainingTime.value.inSeconds == 0) {
        _timer?.cancel();
      } else {
        remainingTime.value = Duration(
          seconds: remainingTime.value.inSeconds - 1,
        );
      }
    });
  }

  void stop() {
    _timer?.cancel();
  }

  void dispose() {
    _timer?.cancel();
    remainingTime.dispose();
  }
}
