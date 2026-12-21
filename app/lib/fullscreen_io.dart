/// Вне веба окно приложения не разворачиваем: хватает раскладки «на весь экран» внутри него.
void setBrowserFullscreen(bool on) {}

void Function() onBrowserFullscreenExit(void Function() cb) => () {};
