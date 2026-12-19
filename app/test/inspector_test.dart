import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart' show Size;
import 'package:flutter_test/flutter_test.dart';
import 'package:neo_tokens_demo/main.dart';
import 'package:neo_tokens_demo/widgets/components.dart';

void main() {
  testWidgets('long-press shows the tokens a card uses', (tester) async {
    tester.view.physicalSize = const Size(390, 844) * 2;
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(NeoDemoApp(inspector: ValueNotifier(true)));
    await tester.pumpAndSettle();

    await tester.longPress(find.byType(MemoryCard).first);
    await tester.pumpAndSettle();

    expect(find.text('Memory card'), findsOneWidget);
    expect(find.text('card.radius'), findsOneWidget);
    expect(find.text('{radius.3}'), findsWidgets);
  });

  testWidgets('inspector sheet golden', tags: ['golden'], (tester) async {
    tester.view.physicalSize = const Size(390, 844) * 2;
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(NeoDemoApp(inspector: ValueNotifier(true)));
    await tester.pumpAndSettle();
    await tester.longPress(find.byType(MemoryCard).first);
    await tester.pumpAndSettle();
    await expectLater(find.byType(NeoDemoApp), matchesGoldenFile('goldens/inspector_light.png'));
  });
}
