import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

/// Hands a file to the browser to save the way it saves any download, under
/// [name]. The address has to be one the browser can open by itself, with
/// its sign-in in the address or in a cookie.
Future<bool> downloadUrlFile(Uri uri, {String? name}) async {
  try {
    final body = web.document.body;
    if (body == null) return false;
    final link = web.HTMLAnchorElement()
      ..href = uri.toString()
      ..download = name ?? ''
      ..style.display = 'none';
    body.appendChild(link);
    link.click();
    link.remove();
    return true;
  } catch (_) {
    return false;
  }
}

/// Saves a file made in the page, the same way.
Future<bool> downloadBytesFile(List<int> bytes, String name) async {
  String? address;
  try {
    final data = bytes is Uint8List ? bytes : Uint8List.fromList(bytes);
    address = web.URL.createObjectURL(web.Blob([data.toJS].toJS));
    return await downloadUrlFile(Uri.parse(address), name: name);
  } catch (_) {
    return false;
  } finally {
    // The browser has the file by the time the click returns; a minute is
    // room to spare before the copy held for it is let go.
    final made = address;
    if (made != null) {
      Future<void>.delayed(const Duration(minutes: 1), () => web.URL.revokeObjectURL(made));
    }
  }
}
