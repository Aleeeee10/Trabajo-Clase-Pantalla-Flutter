import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('La calculadora actualiza los contadores y el total', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Calculadora 2 de Matias Alcivar'), findsOneWidget);
    expect(find.text('Numero de clicks +'), findsOneWidget);
    expect(find.text('Numero de clicks -'), findsOneWidget);
    expect(find.text('25'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsNWidgets(3));

    await tester.tap(find.byTooltip('Aumentar contador'));
    await tester.pump();
    await tester.tap(find.byTooltip('Disminuir contador'));
    await tester.pump();
    await tester.tap(find.byTooltip('Calcular total'));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
    expect(find.text('24'), findsOneWidget);
    expect(find.text('25'), findsOneWidget);

    await tester.tap(find.byTooltip('Reiniciar calculadora'));
    await tester.pump();

    expect(find.text('0'), findsNWidgets(2));
    expect(find.text('25'), findsOneWidget);
  });
}
