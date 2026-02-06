import 'dart:convert';
import 'package:api_flutter/model/quote_model.dart';
import 'package:api_flutter/products/Product_api/Productmodel.dart';
import 'package:api_flutter/todo_api/todo_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiProductServices {
  final String apiUrl = "https://dummyjson.com/products";

  Future<List<Product>> fetchProduct(BuildContext context) async {
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        List<dynamic> quotesFromJson = body['products'];

        if (quotesFromJson.isNotEmpty) {
          return quotesFromJson.map((q) => Product.fromJson(q)).toList();
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error fetching products: $e')));
    }
    return [];
  }
}
