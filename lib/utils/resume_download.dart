import 'package:flutter/foundation.dart';
import 'package:web/web.dart' as web;

void downloadResume() {
  if (!kIsWeb) return;

  final anchor = web.HTMLAnchorElement()
    ..href = 'assets/assets/resume.pdf'
    ..download = 'resume.pdf'
    ..style.display = 'none';

  web.document.body?.append(anchor);
  anchor.click();
  anchor.remove();
}
