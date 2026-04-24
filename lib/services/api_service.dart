import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class ApiService {
  final String apiKey = '7c8706ae0c42828509ca5448d4f2edff';

  Future<List<Movie>> fetchMovies() async {
    final url =
        'https://api.themoviedb.org/3/movie/popular?api_key=$apiKey';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      return (data['results'] as List)
          .map((e) => Movie.fromJson(e))
          .toList();
    } else {
      throw Exception('Gagal ambil data');
    }
  }
}