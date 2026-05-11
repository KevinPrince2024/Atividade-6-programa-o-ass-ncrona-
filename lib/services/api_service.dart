import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/post.dart';

class ApiService {
  static const String baseUrl =
      'https://jsonplaceholder.typicode.com/posts';

  static Future<List<Post>> getPosts() async {
    final response = await http.get(
      Uri.parse(baseUrl),
    );

    if (response.statusCode == 200) {
      return Post.listFromJson(response.body);
    } else {
      throw Exception('Erro ao carregar posts');
    }
  }

  static Future<Post> createPost(Post post) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(post.toJson()),
    );

    return Post.fromJson(
      jsonDecode(response.body),
    );
  }

  static Future<Post> updatePost(Post post) async {
    final response = await http.put(
      Uri.parse('$baseUrl/${post.id}'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(post.toJson()),
    );

    return Post.fromJson(
      jsonDecode(response.body),
    );
  }

  static Future<bool> deletePost(int id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/$id'),
    );

    return response.statusCode == 200;
  }
}