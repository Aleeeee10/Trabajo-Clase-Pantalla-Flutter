import 'package:flutter/material.dart';

class Collaguazo extends StatefulWidget {
  const Collaguazo({super.key});
  @override
  State<Collaguazo> createState() => _CollaguazoState();
}

class _CollaguazoState extends State<Collaguazo> {
  int contador = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('App Bar de Katherine Collaguazo'),
        //leading: const Icon(Icons.refresh_rounded),
        leading: IconButton(
          icon: const Icon(Icons.refresh_rounded),
          onPressed: () {
            setState(() {
              contador = 0;
            });
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.remove),
            onPressed: () {
              setState(() {
                contador = --contador;
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              setState(() {
                contador = ++contador;
              });
            },
          ),
        ],
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$contador',
              style:
                  const TextStyle(fontSize: 160, fontWeight: FontWeight.w100),
            ),
            (contador != 1)
                ? const Text('Clicks', style: TextStyle(fontSize: 25))
                : const Text('Click', style: TextStyle(fontSize: 25))
          ],
        ),
      ),

      floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            FloatingActionButton(
              shape: const StadiumBorder(),
              onPressed: () {
                setState(() {
                  contador = 0;
                });
              },
              child: const Icon(Icons.refresh_outlined),
            ),
            const SizedBox(
              height: 10,
            ),
            FloatingActionButton(
              shape: const StadiumBorder(),
              onPressed: () {
                setState(() {
                  contador++;
                });
              },
              child: const Icon(Icons.plus_one),
            ),
            const SizedBox(
              height: 10,
            ),
            MiBoton(),
          ],
        ));
  }
}

class MiBoton extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      shape: const StadiumBorder(),
      onPressed: () {
        
      },
    
    );
  }
}