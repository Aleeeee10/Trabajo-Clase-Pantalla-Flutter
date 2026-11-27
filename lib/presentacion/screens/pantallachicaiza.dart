
import 'package:flutter/material.dart';

class PantallaChicaiza extends StatefulWidget {
  const PantallaChicaiza({super.key});

  @override
  State<PantallaChicaiza> createState() => _PantallaChicaizaState();
}

class _PantallaChicaizaState extends State<PantallaChicaiza> {

  int valor1 = 0;
  int valor2 = 25;

  int get total => valor1 - valor2;

  void modificarValor1(int cantidad) {
    setState(() {
      valor1 += cantidad;
    });
  }

  void modificarValor2(int cantidad) {
    setState(() {
      valor2 += cantidad;
    });
  }

  void reiniciar() {
    setState(() {
      valor1 = 0;
      valor2 = 25;
    });
  }

  // Widget reutilizable para los botones
  Widget construirBoton({
    required IconData icono,
    required VoidCallback accion,
    required Color color,
  }) {
    return ElevatedButton(
      onPressed: accion,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        padding: const EdgeInsets.all(15),
      ),
      child: Icon(icono),
    );
  }

  // Widget reutilizable para cada contador
  Widget construirContador({
    required String titulo,
    required int valor,
    required Color color,
    required VoidCallback incrementar,
    required VoidCallback disminuir,
  }) {
    return Column(
      children: [
        Text(
          titulo,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        Text(
          '$valor',
          style: TextStyle(
            fontSize: 50,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),

        const SizedBox(height: 15),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            construirBoton(
              icono: Icons.remove,
              accion: disminuir,
              color: Colors.red,
            ),

            const SizedBox(width: 20),

            construirBoton(
              icono: Icons.add,
              accion: incrementar,
              color: Colors.green,
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contador Chicaiza'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // Contador 1
              construirContador(
                titulo: 'Valor 1',
                valor: valor1,
                color: Colors.blue,
                incrementar: () => modificarValor1(1),
                disminuir: () => modificarValor1(-1),
              ),

              const SizedBox(height: 35),

              // Contador 2
              construirContador(
                titulo: 'Valor 2',
                valor: valor2,
                color: Colors.green,
                incrementar: () => modificarValor2(1),
                disminuir: () => modificarValor2(-1),
              ),

              const SizedBox(height: 35),

              // Resultado
              const Text(
                'Total (Valor 1 - Valor 2)',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                '$total',
                style: const TextStyle(
                  fontSize: 55,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
              ),

              const SizedBox(height: 30),

              // Botón reiniciar
              ElevatedButton.icon(
                onPressed: reiniciar,
                icon: const Icon(Icons.refresh),
                label: const Text('Reiniciar contadores'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
