import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

import 'app.dart';

void main() {
  // Clean URLs (/products/ax-ce-001 instead of /#/products/ax-ce-001).
  // The hosting server must rewrite unknown paths to index.html – see README.
  usePathUrlStrategy();
  runApp(const AxoraApp());
}
