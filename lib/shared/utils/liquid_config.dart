import 'package:flutter/foundation.dart';

class LiquidConfig {
  LiquidConfig._();

  static bool enableGlass = !_isUnsupportedPlatform;

  static bool get _isUnsupportedPlatform {
    if (kIsWeb) return true;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
      case TargetPlatform.iOS:
        return false;
      default:
        return true;
    }
  }

  static void disableGlass() {
    enableGlass = false;
  }
}
