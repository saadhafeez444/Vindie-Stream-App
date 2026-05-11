import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:vindie_stream/views/movies_api_screen/movies_api_screen.dart';

import '../series_api_screen/series_api_screen.dart';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
// Ensure your MovieDetailScreen is imported

class MovieListScreenCW extends StatefulWidget {
  const MovieListScreenCW({Key? key}) : super(key: key);

  @override
  _MovieListScreenCWState createState() => _MovieListScreenCWState();
}

class _MovieListScreenCWState extends State<MovieListScreenCW> {
  String? _token;
  List<Movie> _movies = [];
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    try {
      await _getToken();
      if (_token != null) {
        await _fetchVideos();
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = 'Authentication token not found. Please log in.';
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'An unexpected error occurred: $e';
      });
    }
  }

  Future<void> _getToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _token = prefs.getString('token');
    });
  }

  Future<void> _fetchVideos() async {
    const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/videos/getVideos";
    try {
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer $_token',
        },
      );
      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        final List<dynamic> videosJson = responseData['videos'];
        final List<Movie> fetchedMovies = videosJson.where((video) {
          return video['videoType'] == 'Movie';
        }).map((movieJson) {
          return Movie.fromJson(movieJson['videoId']);
        }).toList();

        setState(() {
          _movies = fetchedMovies;
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = 'Failed to load movies. Status Code: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'An error occurred while fetching movies: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vindie Stream Movies'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _errorMessage.isNotEmpty
          ? Center(child: Text(_errorMessage))
          : SingleChildScrollView(
        child: Column(
          children: [
            _buildSectionMovies(
              title: "All Movies",
              movies: _movies,
              seeAll: () {
                // Handle "See all" action here
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionMovies({
    required String title,
    required List<Movie> movies,
    required VoidCallback seeAll,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xff7379BA),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: seeAll,
                child: const Text('See all',
                    style: TextStyle(
                      color: Color(0xff7379BA),
                    )),
              ),
            ],
          ),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: movies.length,
              itemBuilder: (context, index) {
                final movie = movies[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ContentDetailInfoScreenMovie(
                          movie: movie,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    width: 123,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xffE3E4F1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            movie.moviePoster,
                            height: 100,
                            width: 123,
                            fit: BoxFit.fill,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 100,
                                width: 123,
                                color: const Color(0xffE3E4F1),
                                child: const Icon(Icons.error,
                                    color: Colors.black),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}







class SeriesListScreen extends StatefulWidget {
  const SeriesListScreen({Key? key}) : super(key: key);

  @override
  _SeriesListScreenState createState() => _SeriesListScreenState();
}

class _SeriesListScreenState extends State<SeriesListScreen> {
  String? _token;
  List<Series> _series = [];
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _fetchDataSeries();
  }

  Future<void> _fetchDataSeries() async {
    try {
      await _getToken();
      if (_token != null) {
        await _fetchVideoSeries();
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = 'Authentication token not found. Please log in.';
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'An unexpected error occurred: $e';
      });
    }
  }

  Future<void> _getToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _token = prefs.getString('token');
    });
  }

  Future<void> _fetchVideoSeries() async {
    const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/videos/getVideos";

    try {
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer $_token',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        final List<dynamic> videosJson = responseData['videos'];

        final List<Series> fetchedSeries = videosJson.where((video) {
          return video['videoType'] == 'Series';
        }).map((seriesJson) {
          return Series.fromJson(seriesJson['videoId']);
        }).toList();

        setState(() {
          _series = fetchedSeries;
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = 'Failed to load videos. Status Code: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'An error occurred while fetching videos: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vindie Stream Series'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _errorMessage.isNotEmpty
          ? Center(child: Text(_errorMessage))
          : SingleChildScrollView(
        child: Column(
          children: [
            _buildSectionSeries(
              title: "All Series",
              series: _series,
              seeAll: () {
                // Handle "See all" action here
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionSeries({
    required String title,
    required List<Series> series,
    required VoidCallback seeAll,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xff7379BA),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: seeAll,
                child: const Text('See all',
                    style: TextStyle(
                      color: Color(0xff7379BA),
                    )),
              ),
            ],
          ),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: series.length,
              itemBuilder: (context, index) {
                final serie = series[index];
                // Get the poster from the first season
                final posterUrl = serie.seasons.isNotEmpty
                    ? serie.seasons.first.seasonPoster
                    : 'https://via.placeholder.com/150'; // Fallback image

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SeriesDetailScreen(
                          series: serie,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    width: 123,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xffE3E4F1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            posterUrl,
                            height: 100,
                            width: 123,
                            fit: BoxFit.fill,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 100,
                                width: 123,
                                color: const Color(0xffE3E4F1),
                                child: const Icon(Icons.error,
                                    color: Colors.black),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// class SeriesListScreen extends StatefulWidget {
//   const SeriesListScreen({Key? key}) : super(key: key);
//
//   @override
//   _SeriesListScreenState createState() => _SeriesListScreenState();
// }
//
// class _SeriesListScreenState extends State<SeriesListScreen> {
//   String? _token;
//   List<Series> _series = []; // State variable to hold the list of series
//   bool _isLoading = true;
//   String _errorMessage = '';
//
//   @override
//   void initState() {
//     super.initState();
//     _fetchData();
//   }
//
//   Future<void> _fetchData() async {
//     try {
//       await _getToken();
//       if (_token != null) {
//         await _fetchVideos();
//       } else {
//         setState(() {
//           _isLoading = false;
//           _errorMessage = 'Authentication token not found. Please log in.';
//         });
//       }
//     } catch (e) {
//       setState(() {
//         _isLoading = false;
//         _errorMessage = 'An unexpected error occurred: $e';
//       });
//     }
//   }
//
//   Future<void> _getToken() async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     setState(() {
//       _token = prefs.getString('token');
//     });
//   }
//
//   Future<void> _fetchVideos() async {
//     const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/videos/getVideos";
//
//     try {
//       final response = await http.get(
//         Uri.parse(apiUrl),
//         headers: {
//           'Authorization': 'Bearer $_token',
//         },
//       );
//
//       if (response.statusCode == 200) {
//         final Map<String, dynamic> responseData = json.decode(response.body);
//         final List<dynamic> videosJson = responseData['videos'];
//
//         // Filter the videos to get only the series
//         final List<Series> fetchedSeries = videosJson.where((video) {
//           return video['videoType'] == 'Series';
//         }).map((seriesJson) {
//           // Parse the nested 'videoId' object into the Series model
//           return Series.fromJson(seriesJson['videoId']);
//         }).toList();
//
//         setState(() {
//           _series = fetchedSeries;
//           _isLoading = false;
//         });
//       } else {
//         setState(() {
//           _isLoading = false;
//           _errorMessage = 'Failed to load videos. Status Code: ${response.statusCode}';
//         });
//       }
//     } catch (e) {
//       setState(() {
//         _isLoading = false;
//         _errorMessage = 'An error occurred while fetching videos: $e';
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Vindie Stream Series'),
//       ),
//       body: _isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : _errorMessage.isNotEmpty
//           ? Center(child: Text(_errorMessage))
//           : ListView.builder(
//         itemCount: _series.length,
//         itemBuilder: (context, index) {
//           final series = _series[index];
//           // Get the poster from the first season
//           final posterUrl = series.seasons.isNotEmpty
//               ? series.seasons.first.seasonPoster
//               : 'https://via.placeholder.com/150'; // Placeholder if no seasons exist
//
//           return Card(
//             margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//             child: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Row(
//                 children: [
//                   SizedBox(
//                     width: 100,
//                     height: 100,
//                     child: Image.network(
//                       posterUrl,
//                       fit: BoxFit.fill,
//                       errorBuilder: (context, error, stackTrace) {
//                         return const Icon(Icons.broken_image, size: 50);
//                       },
//                     ),
//                   ),
//                   const SizedBox(width: 16.0),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           series.title,
//                           style: const TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 18.0,
//                           ),
//                         ),
//                         const SizedBox(height: 4.0),
//                         Text(series.description),
//                         const SizedBox(height: 8.0),
//                         Text(
//                           'Seasons: ${series.seasons.length}',
//                           style: const TextStyle(fontStyle: FontStyle.italic),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }