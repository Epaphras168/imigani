import 'package:flutter_test/flutter_test.dart';

import 'package:imigani_flutter/main.dart';

void main() {
  testWidgets('App opens on the cover screen', (WidgetTester tester) async {
    await tester.pumpWidget(const ImiganiApp());

    expect(find.text('Imigani'), findsOneWidget);
    expect(find.text('Tangira'), findsOneWidget);
  });

  testWidgets('Tapping Tangira opens the login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const ImiganiApp());

    await tester.tap(find.text('Tangira'));
    await tester.pumpAndSettle();

    expect(find.text('Injira'), findsWidgets);
  });
}
