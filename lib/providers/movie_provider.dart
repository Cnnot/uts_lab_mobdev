import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../services/api_service.dart';
import '../services/local_cache_service.dart';

class MovieProvider with ChangeNotifier {
  List<Movie> movies = [];
  bool isLoading = false;
  String errorMessage = '';

  final ApiService apiService = ApiService();
  final LocalCacheService cacheService = LocalCacheService();

  Future<void> fetchMovies() async {
    isLoading = true;
    notifyListeners();

    try {
      movies = await apiService.fetchMovies();

      await cacheService.saveMovies(movies);

      errorMessage = '';
    } catch (e) {
      movies = await cacheService.getMovies();

      errorMessage = "⚠️ Tidak ada internet, menampilkan data terakhir";
    }

    isLoading = false;
    notifyListeners();
  }

  List<Movie> searchMovies(String query) {
    return movies
        .where((m) =>
            m.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
}