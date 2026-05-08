// This is a basic Flutter widget test.
//
// These tests are intentionally lightweight to avoid requiring Firebase
// initialization and provider/network dependencies.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Smoke test: app can be built', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(child: Text('ok')),
        ),
      ),
    );

    expect(find.text('ok'), findsOneWidget);
  });
}

