import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../movies_api_screen/movies_api_screen.dart';

class AnimesApiScreen extends StatefulWidget {
  const AnimesApiScreen({super.key});

  @override
  State<AnimesApiScreen> createState() => _AnimesApiScreenState();
}

class _AnimesApiScreenState extends State<AnimesApiScreen> {
  final ApiServiceMovies _apiService = ApiServiceMovies();
  late Future<List<Movie>> _moviesFuture;
  List<Movie> _allMovies = [];
  List<Movie> _foundMovies = [];
  final TextEditingController _searchController = TextEditingController();

  // Define your categories based on genre or tags from the API model
  final Map<String, List<String>> _movieCategories = {

    'Top 50 Action Movies': ['Action',],
    'Top 50 Comedy Movies': ['Comedy'],
    'Top 50 Drama Movies': ['Drama', 'Drama'],
    'Top 50 Horror Movies': ['Horror'],
    'Top 50 Romantic Movies': ['Romantic'],
    'Top 50 LGBTQ Movies': ['LGBTQ'],
    'Top 50 Religious Movies': ['Religious'],
    'Top 50 Documentary Movies': ['Documentary'],
    'Top 50 Foreign Movies': ['Foreign'],
    'Top 50 Kids & Family Movies': ['Kids & Family'],
    'Top 50 Thriller Movies': ['Thriller'],
    'Top 50 Science Fiction Movies': ['Science Fiction'],
    'Top 50 Historical Movies': ['Historical'],
    'Top 50 Fantasy Movies': ['Fantasy'],
  };

  @override
  void initState() {
    super.initState();
    _moviesFuture = _apiService.fetchMovies().then((movies) {
      _allMovies = movies;
      _foundMovies = _allMovies;
      return movies;
    });
  }

  void _runFilter(String enteredKeyword) {
    List<Movie> results = [];
    if (enteredKeyword.isEmpty) {
      results = _allMovies;
    } else {
      results = _allMovies
          .where((movie) =>
          movie.title.toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
    }
    setState(() {
      _foundMovies = results;
    });
  }

  // A function to get a shuffled, filtered list of movies for a category
  List<Movie> _getCategoryMovies(List<String> keywords) {
    final filteredMovies = _allMovies.where((movie) {
      // Check both genre and tags for the keywords
      bool matchesGenre = movie.movieDetails.any((detail) =>
          detail.genre.any((g) =>
              keywords.any((k) => g.toLowerCase().contains(k.toLowerCase()))));
      bool matchesTags = movie.movieDetails.any((detail) =>
          detail.tags.any((t) =>
              keywords.any((k) => t.toLowerCase().contains(k.toLowerCase()))));
      return matchesGenre || matchesTags;
    }).toList();

    filteredMovies.shuffle(Random());
    return filteredMovies.take(50).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            const SizedBox(height: 10),
            TextField(
              controller: _searchController,
              onChanged: (value) => _runFilter(value),
              style: const TextStyle(color: Colors.black),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey.shade200,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25.0),
                  borderSide: BorderSide.none,
                ),
                hintText: 'Search for a movie...',
                hintStyle: TextStyle(color: Colors.grey[500]),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: FutureBuilder<List<Movie>>(
                future: _moviesFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator(color: Colors.red));
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.red)));
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text('No movies available.', style: TextStyle(color: Colors.black)));
                  } else {
                    if (_searchController.text.isNotEmpty) {
                      return _foundMovies.isEmpty
                          ? const Center(
                        child: Text(
                          'No movies found.',
                          style: TextStyle(color: Colors.black, fontSize: 18),
                        ),
                      )
                          : GridView.builder(
                        itemCount: _foundMovies.length,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10.0,
                          mainAxisSpacing: 10.0,
                          childAspectRatio: 0.55,
                        ),
                        itemBuilder: (context, index) {
                          final movie = _foundMovies[index];
                          return MovieCard(movie: movie);
                        },
                      );
                    } else {
                      return SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: _movieCategories.keys.map((categoryTitle) {
                            final categoryMovies = _getCategoryMovies(_movieCategories[categoryTitle]!);
                            return MovieCategorySection(
                              title: categoryTitle,
                              movies: categoryMovies,
                            );
                          }).toList(),

                        ),
                      );
                    }
                  }
                },
              ),
            ),

            const SizedBox(height: 65),
          ],
        ),
      ),
    );
  }
}
