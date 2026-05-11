import 'package:flutter/material.dart';

class Atividade1Screen extends StatefulWidget {
  const Atividade1Screen({super.key});

  @override
  State<Atividade1Screen> createState() =>
      _Atividade1ScreenState();
}

class _Atividade1ScreenState
    extends State<Atividade1Screen> {
  String mensagem = '';

  Future<String> fetchUserOrder() {
    return Future.delayed(
      const Duration(seconds: 2),
      () => 'Large Latte',
    );
  }

  Future<void> executar() async {
    setState(() {
      mensagem = 'Buscando pedido...';
    });

    var order = await fetchUserOrder();

    setState(() {
      mensagem = 'Seu pedido é: $order';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Atividade 1'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            Text(
              mensagem,
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: executar,
              child: const Text('Executar Async/Await'),
            ),
          ],
        ),
      ),
    );
  }
}