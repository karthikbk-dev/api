import 'dart:convert';
import 'package:api_flutter/model/quote_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiQuoteServices {
  final String apiUrl = "https://dummyjson.com/quotes";

  Future<List<QuoteModel>> fetchQuotes(BuildContext context) async {
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        List<dynamic> quotesFromJson = body['quotes'];

        if (quotesFromJson.isNotEmpty) {
          return quotesFromJson.map((q) => QuoteModel.fromMap(q)).toList();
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
