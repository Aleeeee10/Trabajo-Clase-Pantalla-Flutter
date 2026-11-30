import 'package:flutter/material.dart';

class Calculadora2Sebastian extends StatefulWidget {
  const Calculadora2Sebastian({super.key});

  @override
  State<Calculadora2Sebastian> createState() => Calculadora2SebastianState();
}

class Calculadora2SebastianState extends State<Calculadora2Sebastian> {
  int clicksSuma = 0;
  int clicksResta = 0;
  bool restaIniciada = false;
  int total = 0;

  void incrementarSuma() {
    setState(() {
      clicksSuma++;
    });
  }

  void decrementarResta() {
    setState(() {
      if (!restaIniciada) {
        clicksResta = 25;
        restaIniciada = true;
      } else if (clicksResta > 0) {
        clicksResta--;
      }
    });
  }

  void calcularTotal() {
    setState(() {
      total = clicksSuma - clicksResta;
    });
  }

  Widget recuadro(String texto) {
    return Container(
      width: 160,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black87),
      ),
      child: Text(
        texto,
        style: Theme.of(context).textTheme.titleMedium,
      ),
    );
  }

  Widget filaCalculadora({
    required String titulo,
    required String valor,
    required String etiquetaBoton,
    required VoidCallback accion,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Column(
          children: [
            recuadro(titulo),
            const SizedBox(height: 8),
            recuadro(valor),
          ],
        ),
        const SizedBox(width: 20),
        BotonSebastian(
          etiqueta: etiquetaBoton,
          onPressed: accion,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Calculadora 2 de Sebastian'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            filaCalculadora(
              titulo: 'Numero de clicks +',
              valor: '$clicksSuma',
              etiquetaBoton: '+',
              accion: incrementarSuma,
            ),
            const SizedBox(height: 24),
            filaCalculadora(
              titulo: 'Numero de clicks -',
              valor: '$clicksResta',
              etiquetaBoton: '-',
              accion: decrementarResta,
            ),
            const SizedBox(height: 24),
            filaCalculadora(
              titulo: 'Total',
              valor: '$total',
              etiquetaBoton: '=',
              accion: calcularTotal,
            ),
          ],
        ),
      ),
    );
  }
}

class BotonSebastian extends StatelessWidget {
  const BotonSebastian({
    required this.etiqueta,
    required this.onPressed,
    super.key,
  });

  final String etiqueta;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 56,
      height: 56,
      child: OutlinedButton(
        onPressed: onPressed,
        child: Text(
          etiqueta,
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}