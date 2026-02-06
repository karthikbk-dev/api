import 'dart:convert';
import 'package:api_flutter/model/quote_model.dart';
import 'package:api_flutter/todo_api/todo_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiTodoServices {
  final String apiUrl = "https://dummyjson.com/todos";

  Future<List<Todo>> fetchTodo(BuildContext context) async {
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        List<dynamic> quotesFromJson = body['todos'];

        if (quotesFromJson.isNotEmpty) {
          return quotesFromJson.map((q) => Todo.fromJson(q)).toList();
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error fetching quotes: $e')));
    }
    return [];
  }
}
