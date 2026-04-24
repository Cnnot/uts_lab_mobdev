import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/movie.dart';

class LocalCacheService {
  Future<void> saveMovies(List<Movie> movies) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> data =
        movies.map((e) => jsonEncode(e.toJson())).toList();

    await prefs.setStringList('movies', data);
  }

  Future<List<Movie>> getMovies() async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getStringList('movies');

    if (data == null) return [];

    return data
        .map((e) => Movie.fromJson(jsonDecode(e)))
        .toList();
  }
}