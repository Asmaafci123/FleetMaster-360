// lib/core/app_lifecycle_observer.dart

import 'package:flutter/widgets.dart';
import 'package:fms/data/data_sources/secure_storage.dart';

class AppLifecycleObserver extends WidgetsBindingObserver {
  final secureStorage = SecureStorageImpl();

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    print("AppLifecycleState: $state");
    if (state == AppLifecycleState.resumed) {
      secureStorage.writeSecureData('isInForeground', 'true');
      print("App in FOREGROUND");
    } else if (state == AppLifecycleState.paused) {
      secureStorage.writeSecureData('isInForeground', 'false');
      print("App in BACKGROUND");
    }
  }
}
