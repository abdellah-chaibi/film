import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:film/main.dart';

void main() {
  testWidgets('Displays the film catalogue and scrolls to the last film', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Film'), findsOneWidget);
    expect(find.text('Inception'), findsOneWidget);
    expect(find.text('2010 • Christopher Nolan'), findsOneWidget);
    expect(find.byIcon(Icons.rocket_launch), findsWidgets);

    await tester.scrollUntilVisible(
      find.text('Jurassic Park'),
      200,
      scrollable: find.byType(Scrollable),
    );

    expect(find.text('1993 • Steven Spielberg'), findsOneWidget);
  });
}
