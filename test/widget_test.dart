// Smoke test: the app boots into the Bestiário without throwing.

import 'package:animais/app/app.dart';
import 'package:animais/core/di/injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App boots and lands on the bestiary', (WidgetTester tester) async {
    configureDependencies();
    await tester.pumpWidget(const AnimaisApp());
    await tester.pump();

    // The MaterialApp.router is up and rendering.
    expect(find.byType(MaterialApp), findsOneWidget);

    // Let async repository loads settle.
    await tester.pumpAndSettle(const Duration(seconds: 1));
  });

  tearDown(getIt.reset);
}
