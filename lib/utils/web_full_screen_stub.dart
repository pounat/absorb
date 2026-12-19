// A browser tab's own full screen. There is none outside a browser.

bool get webFullScreenSupported => false;

bool get webFullScreenOn => false;

void webFullScreenListen(void Function(bool on) changed) {}

Future<bool> webFullScreenEnter() async => false;

Future<void> webFullScreenExit() async {}
