import 'dart:async';
import 'package:flutter/material.dart';

class LoadingTextProvider extends ChangeNotifier {
  int _dots = 0;
  int get dots => _dots;

  Timer? _timer;

  void start() {
    _timer ??= Timer.periodic(const Duration(milliseconds: 500), (_) {
      _dots = (_dots + 1) % 4;
      notifyListeners();
    });
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    stop();
    super.dispose();
  }
}
