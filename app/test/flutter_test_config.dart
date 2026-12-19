import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Load the real fonts so goldens look like the app, not the Ahem test font.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final workSans = FontLoader('Work Sans');
  for (final w in [400, 500, 600]) {
    workSans.addFont(rootBundle.load('assets/fonts/WorkSans-$w.ttf'));
  }
  await workSans.load();
  final icons = FontLoader('MaterialIcons')..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
  await icons.load();
  await testMain();
}
