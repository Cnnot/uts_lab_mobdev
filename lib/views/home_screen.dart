import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movie_provider.dart';
import '../widgets/movie_card.dart';
import '../widgets/loading_shimmer.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List filtered = [];

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<MovieProvider>(context, listen: false)
            .fetchMovies());
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MovieProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Movie App")),
      body: Column(
        children: [
          TextField(
            decoration: InputDecoration(hintText: "Search movie..."),
            onChanged: (value) {
              setState(() {
                filtered = provider.searchMovies(value);
              });
            },
          ),
          Expanded(
            child: provider.isLoading
                ? LoadingShimmer()
                : provider.errorMessage.isNotEmpty
                    ? Center(child: Text(provider.errorMessage))
                    : ListView.builder(
                        itemCount: filtered.isEmpty
                            ? provider.movies.length
                            : filtered.length,
                        itemBuilder: (context, index) {
                          final movie = filtered.isEmpty
                              ? provider.movies[index]
                              : filtered[index];

                          return MovieCard(movie: movie);
                        },
                      ),
          ),
        ],
      ),
    );
  }
}