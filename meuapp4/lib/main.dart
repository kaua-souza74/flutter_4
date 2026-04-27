import 'package:flutter/material.dart';
import 'dart:math'; // Necessário para o Random()

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sorteador SENAI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const SorteadorPage(),
    );
  }
}

class SorteadorPage extends StatefulWidget {
  const SorteadorPage({super.key});

  @override
  State<SorteadorPage> createState() => _SorteadorPageState();
}

class _SorteadorPageState extends State<SorteadorPage> {
  // Variável de Estado
  int numeroSorteado = 0;

  // Lógica do Botão
  void sortearNumero() {
    setState(() {
      // Gera um número aleatório entre 1 e 100
      numeroSorteado = Random().nextInt(100) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 2. Requisitos de Interface: AppBar
      appBar: AppBar(
        title: const Text("Sorteador SENAI"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      // 2. Organização: Use uma Column para centralizar
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "O número sorteado é:",
              style: TextStyle(fontSize: 20),
            ),
            // 2. Visual: O número sorteado deve estar em destaque
            Text(
              "$numeroSorteado",
              style: const TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.bold,
              ),
            ),
            // 2. Espaçamento: Use SizedBox para separar o número do botão
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: sortearNumero,
              child: const Text("Tentar a Sorte"),
            ),
          ],
        ),
      ),
    );
  }
}
