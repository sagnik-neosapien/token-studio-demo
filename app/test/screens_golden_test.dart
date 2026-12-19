@Tags(['golden'])
library;

import 'package:material_ui/material_ui.dart' show Size;
import 'package:flutter_test/flutter_test.dart';
import 'package:neo_tokens_demo/main.dart';

const phone = Size(390, 844);
const desktop = Size(1280, 800);

Future<void> pump(WidgetTester tester, {required bool dark, required int tab, Size size = phone}) async {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(NeoDemoApp(initialDark: dark, initialTab: tab));
  await tester.pumpAndSettle();
}

void main() {
  const screens = {0: 'home', 1: 'ask_neo', 2: 'settings'};
  for (final dark in [false, true]) {
    final mode = dark ? 'dark' : 'light';
    for (final MapEntry(key: tab, value: name) in screens.entries) {
      testWidgets('$name $mode', (tester) async {
        await pump(tester, dark: dark, tab: tab);
        await expectLater(find.byType(NeoDemoApp), matchesGoldenFile('goldens/${name}_$mode.png'));
      });
    }
    testWidgets('home desktop $mode', (tester) async {
      await pump(tester, dark: dark, tab: 0, size: desktop);
      await expectLater(find.byType(NeoDemoApp), matchesGoldenFile('goldens/home_desktop_$mode.png'));
    });
  }
}
