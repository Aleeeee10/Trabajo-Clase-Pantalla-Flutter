import 'package:flutter/material.dart';
import 'presentacion/screens/calculadora2Sebastian.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Calculadora2Sebastian(),
    );
  }
}