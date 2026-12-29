import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/photo.dart';

/// Service untuk mengambil daftar foto dari JSONPlaceholder API.
class PhotoService {
  static const String _endpoint = 'https://jsonplaceholder.typicode.com/photos';

  /// Mengambil seluruh daftar foto (5.000 foto) dari API secara online.
  Future<List<Photo>> getPhotos() async {
    final uri = Uri.parse(_endpoint);

    try {
      final response = await http
          .get(uri)
          .timeout(const Duration(seconds: 20));

      if (response.statusCode != 200) {
        throw Exception('Server mengembalikan status ${response.statusCode}');
      }

      final List<dynamic> jsonList = jsonDecode(response.body) as List<dynamic>;
      return jsonList
          .map((item) => Photo.fromMap(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Gagal memuat foto dari API: $e');
    }
  }
}
