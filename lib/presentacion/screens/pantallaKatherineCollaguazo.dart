import 'package:flutter/material.dart';

class pantallaKatherineCollaguazo extends StatefulWidget {
  const pantallaKatherineCollaguazo({super.key});

  @override
  State<pantallaKatherineCollaguazo> createState() => _PantallaKatherineCollaguazoState();
}

class _PantallaKatherineCollaguazoState extends State<pantallaKatherineCollaguazo> {
  int numeroA = 1;
  int numeroB = 25;
  int? total;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pantalla de botones - Katherine Collaguazo'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 220,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                ),
                child: const Text(
                  'Número de clicks +',
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 8),
              botonGrupo(
                valor: numeroA.toString(),
                icono: Icons.add,
                textoAyuda: 'Sumar uno',
                onPressed: () {
                  setState(() {
                    numeroA++;
                  });
                },
              ),
              const SizedBox(height: 24),
              Container(
                width: 220,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                ),
                child: const Text(
                  'Número de clicks -',
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 8),
              botonGrupo(
                valor: numeroB.toString(),
                icono: Icons.remove,
                textoAyuda: 'Restar uno',
                onPressed: () {
                  setState(() {
                    numeroB--;
                  });
                },
              ),
              const SizedBox(height: 24),
              Container(
                width: 220,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                ),
                child: const Text(
                  'Total',
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 8),
              botonGrupo(
                valor: total?.toString() ?? '',
                icono: Icons.drag_handle,
                textoAyuda: 'Calcular total',
                onPressed: () {
                  setState(() {
                    total = numeroB - numeroA;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class botonGrupo extends StatelessWidget {
  final String valor;
  final IconData icono;
  final String textoAyuda;
  final VoidCallback onPressed;

  const botonGrupo({
    super.key,
    required this.valor,
    required this.icono,
    required this.textoAyuda,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 160,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
          ),
          child: Text(
            valor,
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(width: 12),
        IconButton.filled(
          tooltip: textoAyuda,
          icon: Icon(icono),
          onPressed: onPressed,
        ),
      ],
    );
  }
}