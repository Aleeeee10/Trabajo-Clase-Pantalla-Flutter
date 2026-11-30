import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/presentacion/screens/pantallacristian.dart';

void main() {
  testWidgets('Pantalla Cristian: contadores y total', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: PantallaCristian()));

    expect(find.text('Numero de clicks +'), findsOneWidget);
    expect(find.text('Numero de clicks -'), findsOneWidget);
    expect(find.text('Total'), findsOneWidget);

    expect(find.text('0'), findsNWidgets(3));

    await tester.tap(find.text('+'));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.text('-'));
    await tester.pump();

    expect(find.text('24'), findsWidgets);

    await tester.tap(find.text('='));
    await tester.pump();

    expect(find.text('25'), findsOneWidget);
  });
}
