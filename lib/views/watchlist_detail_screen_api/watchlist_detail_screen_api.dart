
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vindie_stream/views/movies_api_screen/movies_api_screen.dart';
import 'package:vindie_stream/views/series_api_screen/series_api_screen.dart';

import '../../widgets/logged_in_widget.dart';

class WatchlistItem {}
class WatchlistMovie extends WatchlistItem { final Movie movie; WatchlistMovie(this.movie); }
class WatchlistSeries extends WatchlistItem { final Series series; WatchlistSeries(this.series); }
class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();

}

class _WatchlistScreenState extends State<WatchlistScreen> {
  String? _token;
  bool _isLoading = true;
  List<WatchlistItem> _watchlist = [];
  List<WatchlistItem> _filteredWatchlist = [];
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  final String _apiUrl =
      'https://backend-vindie-stream.onrender.com/api/v1/users/get-watchlist-videos';


  @override
  void initState() {
    super.initState();
    _fetchWatchlist();
  }

  Future<void> _fetchWatchlist() async {
    setState(() {
      _isLoading = true;
    });

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token == null) {
      setState(() {
        _token = null;
        _isLoading = false;
      });
      return;
    }

    _token = token;

    try {
      final response = await http.get(
        Uri.parse(_apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_token',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> watchlistJson = data['watchlist'];

        _watchlist = watchlistJson.map((itemJson) {
          final String videoType = itemJson['videoType'];
          final Map<String, dynamic> videoData = itemJson['video'];

          if (videoType == 'movie') {
            return WatchlistMovie(Movie.fromJson(videoData));
          } else if (videoType == 'series') {
            return WatchlistSeries(Series.fromJson(videoData));
          }
          throw Exception('Unknown video type: $videoType');
        }).toList();


        _filteredWatchlist = _watchlist;
        _filterWatchlist(_searchQuery);
      } else {

        throw Exception('Failed to load watchlist. Status code: ${response.statusCode}');
      }
    } catch (e) {
      // Handle network errors or parsing errors
      print('Error fetching watchlist: $e');
      // Optionally show a Snackbar or error message to the user
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  // --- Search/Filtering Logic ---
  void _filterWatchlist(String query) {
    _searchQuery = query.toLowerCase();
    setState(() {
      if (_searchQuery.isEmpty) {
        _filteredWatchlist = _watchlist;
      } else {
        _filteredWatchlist = _watchlist.where((item) {
          String title = '';
          if (item is WatchlistMovie) {
            title = item.movie.title;
          } else if (item is WatchlistSeries) {
            title = item.series.title;
          }
          return title.toLowerCase().contains(_searchQuery);
        }).toList();
      }
    });
  }



  Widget _buildWatchlistCard(WatchlistItem item) {
    String title;
    String posterUrl;
    Widget detailScreen;

    if (item is WatchlistMovie) {
      title = item.movie.title;
      posterUrl = item.movie.moviePoster;
      detailScreen = ContentDetailInfoScreenMovie(movie: item.movie);
    } else if (item is WatchlistSeries) {
      title = item.series.title;
      detailScreen = SeriesDetailScreen(series: item.series);

      if (item.series.seasons.isNotEmpty) {
        posterUrl = item.series.seasons.first.seasonPoster;
      } else {

        posterUrl = 'https://example.com/placeholder_image.jpg';
      }
    } else {
      return const SizedBox.shrink();
    }

    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => detailScreen));
      },
      child: Card(
       color: Colors.white,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[

            Expanded(
              child: Image.network(
                posterUrl,
                fit: BoxFit.fill,

                errorBuilder: (context, error, stackTrace) =>
                const Center(child: Icon(Icons.broken_image, size: 40)),
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },
              ),
            ),

            // Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(title: const Text('My Watchlist', style: TextStyle(fontWeight: FontWeight.bold),),
        centerTitle: true,
          backgroundColor: Colors.white,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_token == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('My Watchlist')),
        body: NotLoggedInWidget(),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('My Watchlist', style: TextStyle(fontWeight: FontWeight.bold),

        ),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: <Widget>[
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: 'Search Watchlist',
                hintText: 'Search by title...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
              onChanged: _filterWatchlist,
            ),
          ),

          // Watchlist Content
          Expanded(
            child: _filteredWatchlist.isEmpty && _searchQuery.isNotEmpty
                ? const Center(child: Text('No matching items found in your watchlist.'))
                : _filteredWatchlist.isEmpty && _searchQuery.isEmpty
                ? const Center(child: Text('Your watchlist is empty.'))
                : GridView.builder(
              padding: const EdgeInsets.all(8.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, // Show 3 items per row
                crossAxisSpacing: 8.0,
                mainAxisSpacing: 8.0,
                childAspectRatio: 0.65, // Adjust this ratio for card height (e.g., 0.65 for taller cards)
              ),
              itemCount: _filteredWatchlist.length,
              itemBuilder: (context, index) {
                return _buildWatchlistCard(_filteredWatchlist[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}