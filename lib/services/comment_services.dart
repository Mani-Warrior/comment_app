import 'dart:convert';

import 'package:ostrum/models/comment_model.dart';
import 'package:http/http.dart' as http;

class CommentServices {
  final http.Client client;
  CommentServices(this.client);
  Future<List<CommentModel>> fetchComments() async{
    final response = await client.get(
      Uri.parse('https://jsonplaceholder.typicode.com/comments'),
      headers: {
        'Content-Type': 'application/json',
      },
    );
    final List data = jsonDecode(response.body);
    return data.map((e) => CommentModel.fromJson(e)).toList();
  }
}