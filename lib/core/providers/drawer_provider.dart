import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DrawerNotifier extends StateNotifier<bool> {
  DrawerNotifier() : super(false);

  DateTime? _lastToggle;
  static const _debounce = Duration(milliseconds: 300);

  void open() {
    if (kDebugMode) debugPrint('[DrawerNotifier] open() called (was: $state)');
    state = true;
    _lastToggle = DateTime.now();
  }

  void close() {
    if (kDebugMode) debugPrint('[DrawerNotifier] close() called (was: $state)');
    state = false;
    _lastToggle = DateTime.now();
  }

  void toggle() {
    final now = DateTime.now();
    if (_lastToggle != null && now.difference(_lastToggle!) < _debounce) {
      if (kDebugMode) debugPrint('[DrawerNotifier] toggle() ignored due to debounce');
      return;
    }
    if (kDebugMode) debugPrint('[DrawerNotifier] toggle() called (was: $state)');
    state = !state;
    _lastToggle = now;
  }
}

final drawerProvider = StateNotifierProvider<DrawerNotifier, bool>((ref) {
  return DrawerNotifier();
});
