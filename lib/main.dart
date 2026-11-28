import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentacion/screens/pantallaKatherineCollaguazo.dart';
import 'package:flutter_application_1/presentacion/screens/pantalla_collaguazo.dart';
import 'package:flutter_application_1/presentacion/screens/screenConteo.dart';
//import 'presentacion/screens/mipantalla.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const pantallaKatherineCollaguazo(),
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.amberAccent),
    );
  }
}