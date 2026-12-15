import 'dart:io';
import 'dart:ui';

import 'package:window_manager/window_manager.dart';

void adjustWindowSize() {
  if (!Platform.isWindows && !Platform.isLinux && !Platform.isMacOS) {
    return;
  }

  final window = WindowManager.instance.getCurrent();
  if (window == null) return;

  final size = const Size(1000, 434).toNative();
  window.titleBarStyle = TitleBarStyle.normal;
  // Only macOS hid the window buttons with window_manager 0.5.
  if (Platform.isMacOS) {
    window.isWindowControlButtonsVisible = false;
  }
  window.setSize(size, false);
  window.minimumSize = size;
  window.center();
  window.show();
}
