// Stub for window_manager package

class WindowManager {
  static WindowManager instance = WindowManager();
  
  final List<WindowListener> _listeners = [];
  
  Future<void> ensureInitialized() async {}
  Future<void> setTitle(String title) async {}
  Future<void> setMinimumSize(dynamic size) async {}
  Future<void> setMaximumSize(dynamic size) async {}
  Future<void> setFullScreen(bool fullScreen) async {}
  
  void addListener(WindowListener listener) {
    _listeners.add(listener);
  }
  
  void removeListener(WindowListener listener) {
    _listeners.remove(listener);
  }
}

/// Global instance of WindowManager
final windowManager = WindowManager.instance;

/// Mixin for window event listeners
/// Use this with 'with' keyword in your State class
mixin WindowListener {
  void onWindowClose() {}
  void onWindowFocus() {}
  void onWindowBlur() {}
  void onWindowMaximize() {}
  void onWindowUnmaximize() {}
  void onWindowMinimize() {}
  void onWindowRestore() {}
  void onWindowResize() {}
  void onWindowMove() {}
  void onWindowEnterFullScreen() {}
  void onWindowLeaveFullScreen() {}
}
