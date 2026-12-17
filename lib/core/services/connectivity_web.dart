import 'dart:async';
import 'dart:js_interop';
import 'package:web/web.dart' as web;

bool getCurrentOnlineStatus() => web.window.navigator.onLine;

Stream<bool> watchOnlineStatus() {
  final controller = StreamController<bool>.broadcast();
  controller.add(web.window.navigator.onLine);

  void onOnline(web.Event _) => controller.add(true);
  void onOffline(web.Event _) => controller.add(false);

  final jsOnline = onOnline.toJS;
  final jsOffline = onOffline.toJS;

  web.window.addEventListener('online', jsOnline);
  web.window.addEventListener('offline', jsOffline);

  controller.onCancel = () {
    web.window.removeEventListener('online', jsOnline);
    web.window.removeEventListener('offline', jsOffline);
  };

  return controller.stream;
}
