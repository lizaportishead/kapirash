import 'dart:js_interop';

import 'package:web/web.dart' as web;

/// Разворачивает всю страницу на экран и обратно.
void setBrowserFullscreen(bool on) {
  if (on) {
    web.document.documentElement?.requestFullscreen();
  } else if (web.document.fullscreenElement != null) {
    web.document.exitFullscreen();
  }
}

/// Сообщает о выходе из полного экрана (например, по Esc). Возвращает отписку.
void Function() onBrowserFullscreenExit(void Function() cb) {
  final listener = ((web.Event _) {
    if (web.document.fullscreenElement == null) cb();
  }).toJS;
  web.document.addEventListener('fullscreenchange', listener);
  return () => web.document.removeEventListener('fullscreenchange', listener);
}
