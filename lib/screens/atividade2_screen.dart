import 'package:flutter/material.dart';

class Atividade2Screen extends StatefulWidget {
  const Atividade2Screen({super.key});

  @override
  State<Atividade2Screen> createState() =>
      _Atividade2ScreenState();
}

class _Atividade2ScreenState
    extends State<Atividade2Screen> {
  String mensagem = '';

  Future<String> fetchUserOrder() {
    return Future.delayed(
      const Duration(seconds: 2),
      () => throw Exception('Falha ao buscar pedido'),
    );
  }

  Future<void> executar() async {
    try {
      setState(() {
        mensagem = 'Buscando pedido...';
      });

      var order = await fetchUserOrder();

      setState(() {
        mensagem = order;
      });
    } catch (e) {
      setState(() {
        mensagem = 'Erro: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Atividade 2'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            Text(
              mensagem,
              style: const TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: executar,
              child: const Text('Testar Erro Async'),
            ),
          ],
        ),
      ),
    );
  }
}