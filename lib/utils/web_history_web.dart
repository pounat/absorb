import 'package:web/web.dart' as web;

/// Steps the browser back one entry in its history.
void historyBack() => web.window.history.back();
