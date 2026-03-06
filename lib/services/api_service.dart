import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/book.dart';

class ApiService {
  static const String _base = 'https://openlibrary.org';

  /// Fetch books from OpenLibrary Search API using [query].
  /// Throws Exception on network or parsing errors.
  Future<List<Book>> fetchBooks(String query) async {
    final uri = Uri.parse('$_base/search.json?q=${Uri.encodeComponent(query)}');
    try {
      final resp = await http.get(uri).timeout(const Duration(seconds: 12));
      if (resp.statusCode == 200) {
        final data = json.decode(resp.body) as Map<String, dynamic>;
        final docs = (data['docs'] as List<dynamic>? ) ?? [];
        return docs.map((d) => Book.fromJson(d as Map<String, dynamic>)).toList();
      } else {
        throw Exception('Server returned status ${resp.statusCode}');
      }
    } catch (e) {
      // Re-throw as a generic exception with message so UI can show it.
      throw Exception('Failed to fetch books: $e');
    }
  }
}
