import 'package:flutter/foundation.dart';

class AppFlowProvider extends ChangeNotifier {
  bool _initialized = false;
  bool _goToOnboarding = false;

  bool get initialized => _initialized;
  bool get goToOnboarding => _goToOnboarding;

  Future<void> initApp() async {
    await Future.delayed(const Duration(seconds: 5));

    _initialized = true;
    _goToOnboarding = true; 
    notifyListeners();
  }
}
