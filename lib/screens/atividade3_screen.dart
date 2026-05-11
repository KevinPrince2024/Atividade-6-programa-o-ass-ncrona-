import 'package:flutter/material.dart';

import '../models/post.dart';
import '../services/api_service.dart';

class Atividade3Screen extends StatefulWidget {
  @override
  State<Atividade3Screen> createState() =>
      _Atividade3ScreenState();
}

class _Atividade3ScreenState
    extends State<Atividade3Screen> {
  List<Post> posts = [];

  final titleController = TextEditingController();
  final bodyController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadPosts();
  }

  Future<void> loadPosts() async {
    final data = await ApiService.getPosts();

    setState(() {
      posts = data.take(10).toList();
    });
  }

  Future<void> createPost() async {
    Post post = Post(
      userId: 1,
      id: 101,
      title: titleController.text,
      body: bodyController.text,
    );

    await ApiService.createPost(post);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('POST realizado'),
      ),
    );
  }

  Future<void> updatePost() async {
    Post post = Post(
      userId: 1,
      id: 1,
      title: titleController.text,
      body: bodyController.text,
    );

    await ApiService.updatePost(post);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('PUT realizado'),
      ),
    );
  }

  Future<void> deletePost() async {
    await ApiService.deletePost(1);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('DELETE realizado'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Atividade 3 - HTTP CRUD'),
      ),
      body: Padding(
  padding: const EdgeInsets.all(12),
  child: Column(
    children: [

      const Text(
         'Agradeço ao professor Luiz Gustavo Diniz de Oliveira Véras '
  'pela proposta desta atividade muito dificil e desafiadora kkk, que contribuiu '
  'significativamente para o aprendizado de programação assíncrona, '
  'requisições HTTP e desenvolvimento com Flutter.\n\n'
  'Sistema CRUD utilizando Flutter e operações de rede.',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),

      const SizedBox(height: 20),

            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Título',
              ),
            ),

            TextField(
              controller: bodyController,
              decoration: const InputDecoration(
                labelText: 'Descrição',
              ),
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 10,
              children: [
                ElevatedButton(
                  onPressed: createPost,
                  child: const Text('POST'),
                ),

                ElevatedButton(
                  onPressed: updatePost,
                  child: const Text('PUT'),
                ),

                ElevatedButton(
                  onPressed: deletePost,
                  child: const Text('DELETE'),
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              'GET LISTA',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  final post = posts[index];

                  return Card(
                    child: ListTile(
                      title: Text(post.title),
                      subtitle: Text(post.body),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}