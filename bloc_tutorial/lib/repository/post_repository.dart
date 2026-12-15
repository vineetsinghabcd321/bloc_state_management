import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:bloc_tutorial/bloc/model/posts_model.dart';
import 'package:http/http.dart' as http;

class PostRepository {
  Future<List<PostModel>> fetchPost() async {
    try {
      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/comments'),
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body) as List;
        return body.map((e) {
          return PostModel(
            id: e['id'] as int,
            postId: e['postId'] as int,
            email: e['email'] as String,
            body: e['body'] as String,
          );
        }).toList();
      }
    } on SocketException {
      throw Exception('error due to SocketException');
    } on TimeoutException {
      throw Exception('error due to timeout Exception');
    }
    throw Exception('error while fetching data');
  }
}
