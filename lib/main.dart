import 'package:flutter/material.dart';

import 'screens/atividade1_screen.dart';
import 'screens/atividade2_screen.dart';
import 'screens/atividade3_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PDMI6 - Aula 6',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercícios Aula 6'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              child: const Text('Atividade 1 - Async/Await'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const Atividade1Screen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              child: const Text('Atividade 2 - Tratamento de Erros'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const Atividade2Screen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              child: const Text('Atividade 3 - HTTP CRUD'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Atividade3Screen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}