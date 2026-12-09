import 'package:lucidum_legalis/main.dart';
import 'package:lucidum_legalis/utils/constants.dart';
import 'package:window_manager/window_manager.dart';

class WindowService {
  static final WindowService _instance = WindowService._internal();
  factory WindowService() => _instance;
  WindowService._internal();

  int _attempts = 0;

  void ensureInitialized() {
    final window = WindowManager.instance.getCurrent();
    if (window == null) {
      // The runner creates the native window before Dart starts, but
      // nativeapi may not have registered it during the first few milliseconds.
      if (_attempts++ < 20) {
        Future.delayed(const Duration(milliseconds: 100), ensureInitialized);
      }
      return;
    }
    _attempts = 0;

    window.title = App.title;
    window.minimumSize = App.windowMinSize.toNative();

    if (appSettings.isWindowMaximized.value) {
      window.maximize();
    }

    window.addListener((event) {
      if (event is WindowMaximizedEvent || event is WindowRestoredEvent) {
        appSettings.isWindowMaximized.value = window.isMaximized;
      }
    });
  }
}
