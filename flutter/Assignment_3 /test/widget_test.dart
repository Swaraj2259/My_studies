import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:my_app/main.dart';

void main() {
  testWidgets('AnimationDemo smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: AnimationDemo()));

    expect(find.text('Animated Container'), findsOneWidget);
    expect(find.text('Animate'), findsOneWidget);

    await tester.tap(find.text('Animate'));
    await tester.pump();
  });
}
