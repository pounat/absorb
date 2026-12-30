import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../l10n/app_localizations.dart';
import '../services/audnext/client.dart';

String _time(int? ms) {
  if (ms == null) return '—';
  final d = Duration(milliseconds: ms);
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(d.inHours)}:${two(d.inMinutes % 60)}:${two(d.inSeconds % 60)}';
}

Future<String?> showAudnextConflict(BuildContext context, Json conflict) {
  final l = AppLocalizations.of(context)!;
  return showDialog<String>(
    context: context,
    builder: (context) {
      Widget option(String title, int? ms, String choice) => ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Icon(
          choice == 'current'
              ? Icons.cloud_outlined
              : Icons.phone_android_rounded,
        ),
        title: Text(title),
        subtitle: Text(_time(ms)),
        onTap: () => Navigator.pop(context, choice),
      );
      return AlertDialog(
        title: Text(l.audnextConflict),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (conflict['title'] != null)
                Text(
                  conflict['title'],
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              Text(l.audnextConflictHint),
              option(
                l.audnextServerPosition,
                conflict['current']['position']?['book_ms'],
                'current',
              ),
              if (!(conflict['reasons'] as List).contains(
                'unmapped_media_version',
              ))
                option(
                  l.audnextThisDevice,
                  conflict['branch_position']['book_ms'],
                  'branch',
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l.later),
          ),
        ],
      );
    },
  );
}

/// Only public challenge parameters enter this view. Passwords, cookies and
/// the optional binding code stay in the native login form.
class AudnextVerification extends StatefulWidget {
  final Json options;
  const AudnextVerification(this.options, {super.key});
  @override
  State<AudnextVerification> createState() => _AudnextVerificationState();
}

class _AudnextVerificationState extends State<AudnextVerification> {
  late final WebViewController _controller;
  Timer? _timer;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    final options = base64Encode(utf8.encode(jsonEncode(widget.options)));
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) {
            if (!request.isMainFrame ||
                request.url.startsWith('data:text/html') ||
                request.url == 'about:blank')
              return NavigationDecision.navigate;
            return NavigationDecision.prevent;
          },
        ),
      )
      ..addJavaScriptChannel(
        'AudnextProof',
        onMessageReceived: (message) {
          try {
            final response = jsonDecode(message.message);
            const keys = [
              'lot_number',
              'captcha_output',
              'pass_token',
              'gen_time',
            ];
            if (response is Json &&
                keys.every(
                  (k) =>
                      response[k] is String &&
                      (response[k] as String).isNotEmpty,
                )) {
              _finish({for (final k in keys) k: response[k]});
              return;
            }
          } catch (_) {}
          _finish(null);
        },
      )
      ..loadHtmlString(
        '''
<!doctype html>
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="referrer" content="no-referrer">
<script>
function send(value){AudnextProof.postMessage(JSON.stringify(value));}
function start(){
  initGeetest4(JSON.parse(atob("$options")), function(captcha){
    captcha.onReady(function(){captcha.showCaptcha();})
      .onSuccess(function(){send(captcha.getValidate());})
      .onError(function(){send(null);})
      .onClose(function(){send(null);});
  });
}
</script>
<script src="https://static.geetest.com/v4/gt4.js" onload="start()" onerror="send(null)"></script>''',
      );
    _timer = Timer(const Duration(minutes: 2), () => _finish(null));
  }

  void _finish(Json? result) {
    if (!mounted || _done || ModalRoute.of(context)?.isCurrent != true) return;
    _done = true;
    Navigator.of(context).pop(result);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(AppLocalizations.of(context)!.audnextVerify)),
    body: SafeArea(child: WebViewWidget(controller: _controller)),
  );
}
