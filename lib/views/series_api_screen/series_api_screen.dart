import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:chewie/chewie.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:video_player/video_player.dart';
import 'package:vindie_stream/views/register_api/register.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../widgets/action_button.dart';
import '../../widgets/watch_list.dart';
import '../log_in/log_in.dart';
import '../shorts_screen/shorts_screen.dart' hide CustomActionButton;

List<Series> seriesFromJson(String str) => List<Series>.from(json.decode(str).map((x) => Series.fromJson(x)));

String seriesToJson(List<Series> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Series {
  String id;
  String title;
  String description;
  String videoType;
  String creator;
  List<Season> seasons;
  DateTime createdAt;
  DateTime updatedAt;
  int v;

  Series({
    required this.id,
    required this.title,
    required this.description,
    required this.videoType,
    required this.creator,
    required this.seasons,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory Series.fromJson(Map<String, dynamic> json) => Series(
    id: json["_id"],
    title: json["title"],
    description: json["description"],
    videoType: json["videoType"],
    creator: json["creator"],
    seasons: List<Season>.from(json["seasons"].map((x) => Season.fromJson(x))),
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "description": description,
    "videoType": videoType,
    "creator": creator,
    "seasons": List<dynamic>.from(seasons.map((x) => x.toJson())),
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
    "__v": v,
  };
}
class Season {
  int seasonNumber;
  String seasonPoster;
  List<Episode> episodes;

  Season({
    required this.seasonNumber,
    required this.seasonPoster,
    required this.episodes,
  });

  factory Season.fromJson(Map<String, dynamic> json) => Season(
    seasonNumber: json["seasonNumber"],
    seasonPoster: json["seasonPoster"],
    episodes: List<Episode>.from(json["episodes"].map((x) => Episode.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "seasonNumber": seasonNumber,
    "seasonPoster": seasonPoster,
    "episodes": List<dynamic>.from(episodes.map((x) => x.toJson())),
  };
}
class Episode {
  int episodeNumber;
  String episodePoster;
  String videoUrl;
  dynamic trailerUrl;
  List<dynamic> episodeDetails;
  List<dynamic> views;
  List<dynamic> likes;
  List<dynamic> dislikes;
  List<dynamic> shares;

  Episode({
    required this.episodeNumber,
    required this.episodePoster,
    required this.videoUrl,
    this.trailerUrl,
    required this.episodeDetails,
    required this.views,
    required this.likes,
    required this.dislikes,
    required this.shares,
  });

  factory Episode.fromJson(Map<String, dynamic> json) => Episode(
    episodeNumber: json["episodeNumber"],
    episodePoster: json["episodePoster"],
    videoUrl: json["videoUrl"],
    trailerUrl: json["trailerUrl"],
    episodeDetails: List<dynamic>.from(json["episodeDetails"].map((x) => x)),
    views: List<dynamic>.from(json["views"].map((x) => x)),
    likes: List<dynamic>.from(json["likes"].map((x) => x)),
    dislikes: List<dynamic>.from(json["dislikes"].map((x) => x)),
    shares: List<dynamic>.from(json["shares"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "episodeNumber": episodeNumber,
    "episodePoster": episodePoster,
    "videoUrl": videoUrl,
    "trailerUrl": trailerUrl,
    "episodeDetails": List<dynamic>.from(episodeDetails.map((x) => x)),
    "views": List<dynamic>.from(views.map((x) => x)),
    "likes": List<dynamic>.from(likes.map((x) => x)),
    "dislikes": List<dynamic>.from(dislikes.map((x) => x)),
    "shares": List<dynamic>.from(shares.map((x) => x)),
  };
}
class ApiServiceSeries {
  static const String seriesApiUrl = 'https://backend-vindie-stream.onrender.com/api/v1/videos/series';

  Future<List<Series>> fetchSeries() async {
    try {
      final response = await http.get(Uri.parse(seriesApiUrl));

      if (response.statusCode == 200) {
        final List<dynamic> jsonResponse = json.decode(response.body);
        return jsonResponse.map((json) => Series.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load series. Status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to connect to the API: $e');
    }
  }
}
class SeriesService {
  // Corrected Base URL to stop before the dynamic ID
  final String _baseUrl = 'https://backend-vindie-stream.onrender.com/api/v1/users/';
  final String _videoType = 'series'; // Required by the API

  Future<String?> _getToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  Future<bool> updateSeries({
    required String videoId,
    String? newTitle,
    String? newDescription,
  }) async {
    final token = await _getToken();

    if (token == null) {
      print('Error: Auth token not found.');
      return false;
    }

    // CORRECTED URL: Now uses videoId (from Movie.id) in the path
    final String url = '$_baseUrl$videoId/update';

    // Construct the body: only send non-null and relevant fields.
    final Map<String, dynamic> body = {
      // NOTE: The videoId is in both the URL path and the body based on your Postman image.
      // Although redundant, we follow the structure shown in the Postman request.
      'videoId': videoId,
      'videoType': _videoType,
    };
    if (newTitle != null && newTitle.isNotEmpty) {
      body['title'] = newTitle;
    }
    if (newDescription != null && newDescription.isNotEmpty) {
      body['description'] = newDescription;
    }

    try {
      final response = await http.put(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token', // Include the authentication token
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        // Successful API call - check the body for confirmation (optional but good)
        final responseBody = jsonDecode(response.body);
        // The API returns 'success: true', so we can return true
        return responseBody['success'] == true;
      } else {
        print('API Error: ${response.statusCode} - ${response.body}');
        return false;
      }
    } catch (e) {
      print('Network/Parsing Error: $e');
      return false;
    }
  }
}

// class SeriesScreen extends StatefulWidget {
//   const SeriesScreen({Key? key}) : super(key: key);
//
//   @override
//   State<SeriesScreen> createState() => _SeriesScreenState();
// }
//
// class _SeriesScreenState extends State<SeriesScreen> {
//
//
//   final ApiServiceSeries _apiService = ApiServiceSeries();
//   late Future<List<Series>> _seriesFuture;
//   List<Series> _allSeries = [];
//   List<Series> _foundSeries = [];
//   final TextEditingController _searchController = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     _seriesFuture = _apiService.fetchSeries();
//   }
//
//   void _runFilter(String enteredKeyword) {
//     List<Series> results = [];
//     if (enteredKeyword.isEmpty) {
//       results = _allSeries;
//     } else {
//       results = _allSeries
//           .where((series) =>
//           series.title.toLowerCase().contains(enteredKeyword.toLowerCase()))
//           .toList();
//     }
//     setState(() {
//       _foundSeries = results;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//
//       body: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: _searchController,
//               onChanged: (value) => _runFilter(value),
//               style: const TextStyle(color: Colors.black),
//               decoration: InputDecoration(
//                 filled: true,
//                 fillColor: Color(0xffF7F8FA),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(25.0),
//                   borderSide: BorderSide.none,
//                 ),
//                 hintText: 'Search for a series...',
//                 hintStyle: TextStyle(color: Colors.grey[500]),
//                 prefixIcon: const Icon(Icons.search, color: Colors.grey),
//               ),
//             ),
//             const SizedBox(height: 15),
//             Expanded(
//               child: FutureBuilder<List<Series>>(
//                 future: _seriesFuture,
//                 builder: (context, snapshot) {
//                   if (snapshot.connectionState == ConnectionState.waiting) {
//                     return const Center(child: CircularProgressIndicator(color: Colors.red));
//                   } else if (snapshot.hasError) {
//                     return Center(child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.red)));
//                   } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//                     return const Center(child: Text('No series available.', style: TextStyle(color: Colors.white)));
//                   } else {
//                     if (_allSeries.isEmpty) {
//                       _allSeries = snapshot.data!;
//                       _foundSeries = _allSeries;
//                     }
//                     return _foundSeries.isEmpty
//                         ? const Center(
//                       child: Text(
//                         'No series found.',
//                         style: TextStyle(color: Colors.white, fontSize: 18),
//                       ),
//                     )
//                         : GridView.builder(
//                       itemCount: _foundSeries.length,
//                       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                         crossAxisCount: 2,
//                         crossAxisSpacing: 10.0,
//                         mainAxisSpacing: 10.0,
//                         childAspectRatio: 0.65,
//                       ),
//                       itemBuilder: (context, index) {
//                         final seriesItem = _foundSeries[index];
//                         final firstSeason = seriesItem.seasons.isNotEmpty ? seriesItem.seasons.first : null;
//                         final posterUrl = firstSeason?.seasonPoster ?? '';
//
//                         return GestureDetector(
//                           onTap: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => SeriesDetailScreen(series: seriesItem),
//                               ),
//                             );
//                           },
//                           child: Card(
//                             color: Color(0xffF7F8FA),
//                             elevation: 5,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(15.0),
//                             ),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.stretch,
//                               children: [
//                                 Expanded(
//                                   child: ClipRRect(
//                                     borderRadius: const BorderRadius.vertical(top: Radius.circular(15.0)),
//                                     child: posterUrl.isNotEmpty
//                                         ? Image.network(
//                                       posterUrl,
//                                       fit: BoxFit.fill,
//                                       errorBuilder: (context, error, stackTrace) =>
//                                       const Center(child: Icon(Icons.tv, color: Colors.grey, size: 50)),
//                                     )
//                                         : const Center(child: Icon(Icons.tv, color: Colors.grey, size: 50)),
//                                   ),
//                                 ),
//                                 Padding(
//                                   padding: const EdgeInsets.all(8.0),
//                                   child: Text(
//                                     seriesItem.title,
//                                     textAlign: TextAlign.center,
//                                     maxLines: 2,
//                                     overflow: TextOverflow.ellipsis,
//                                     style: const TextStyle(
//                                       color: Colors.black,
//                                       fontWeight: FontWeight.bold,
//                                       fontSize: 16,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       },
//                     );
//                   }
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class SeriesScreen extends StatefulWidget {
  const SeriesScreen({Key? key}) : super(key: key);

  @override
  State<SeriesScreen> createState() => _SeriesScreenState();
}

class _SeriesScreenState extends State<SeriesScreen> {
  final ApiServiceSeries _apiService = ApiServiceSeries();

  late Future<List<Series>> _seriesFuture;
  List<Series> _allSeries = [];
  List<Series> _foundSeries = [];
  final TextEditingController _searchController = TextEditingController();

  // A list of random category titles
  final List<String> _categoryTitles = [
    'Top 50 Series',
    'Top 50 Action Series',
    'Top 50 Comedy Series',
    'Top 50 Drama Series',
    'Top 50 Thriller Series',
    'Top 50 Horror Series',
    'Top 50 Romantic Series',
    'Top 50 Mystery Series',
    'Top 50 Fantasy Series',
    'Top 50 Science Fiction Series',
    'Top 50 Historical Series',
    'Top 50 Historical Series',
    'Top 50 Crime Series',
    'Top 50 Religious Series',
    'Top 50 Adventure Series',
    'Top 50 Documentary series',
    'Top 50 Animated Series',







  ];
  // Map<String, List<String>> _categoryTitles = {
  //   'Top 50 Series' : ['Action'],
  //   'Top 50 Action Series' : ['Comedy'],
  //   'Top 50 Comedy Series' : ['Drama', 'Drama'],
  //   'Top 50 Drama Series' : ['Horror'],
  //   'Top 50 Thriller Series': ['Romantic'],
  //   'Top 50 Horror Series' : ['LGBTQ'],
  //   'Top 50 Romantic Series' : ['Religious'],
  //   'Top 50 Mystery Series' : ['Documentary'],
  //   'Top 50 Fantasy Series' : ['Foreign'],
  //   'Top 50 Science Fiction Series' : ['Kids & Family'],
  //   'Top 50 Historical Series' : ['Thriller'],
  //
  //   'Top 50 Crime Series' : ['Science Fiction'],
  //   'Top 50 Religious Series' : ['Historical'],
  //   'Top 50 Adventure Series' : ['Fantasy'],
  //   'Top 50 Documentary series' : ['Documentary'],
  //   'Top 50 Animated Series' : ['Animated'],
  //
  //
  // };

  @override
  void initState() {
    super.initState();
    _seriesFuture = _apiService.fetchSeries().then((seriesList) {
      _allSeries = seriesList;
      _foundSeries = _allSeries;
      return seriesList;
    });
  }

  void _runFilter(String enteredKeyword) {
    List<Series> results = [];
    if (enteredKeyword.isEmpty) {
      results = _allSeries;
    } else {
      results = _allSeries
          .where((series) =>
          series.title.toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
    }
    setState(() {
      _foundSeries = results;
    });
  }

  // A function to get a shuffled list of a subset of all series for a category
  List<Series> _getCategorySeries(int count) {
    // Shuffle the entire list
    _allSeries.shuffle(Random());

    return _allSeries.take(count).toList();
  }

  // List<Series> _getCategoryMovies(List<String> keywords) {
  //   final filteredSeries = _allSeries.where((movie) {
  //     // Check both genre and tags for the keywords
  //     bool matchesGenre = movie.seasons.any((detail) =>
  //         detail.genre.any((g) =>
  //             keywords.any((k) => g.toLowerCase().contains(k.toLowerCase()))));
  //     bool matchesTags = movie.movieDetails.any((detail) =>
  //         detail.tags.any((t) =>
  //             keywords.any((k) => t.toLowerCase().contains(k.toLowerCase()))));
  //     return matchesGenre || matchesTags;
  //   }).toList();
  //
  //   filteredMovies.shuffle(Random());
  //   return filteredMovies.take(50).toList();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            const SizedBox(height: 15),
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
                hintText: 'Search for a series...',
                hintStyle: TextStyle(color: Colors.grey[500]),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: FutureBuilder<List<Series>>(
                future: _seriesFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator(color: Colors.red));
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.red)));
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text('No series available.', style: TextStyle(color: Colors.black)));
                  } else {
                    if (_searchController.text.isNotEmpty) {
                      return _foundSeries.isEmpty
                          ? const Center(
                        child: Text(
                          'No series found.',
                          style: TextStyle(color: Colors.black, fontSize: 18),
                        ),
                      )
                          : GridView.builder(
                        itemCount: _foundSeries.length,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10.0,
                          mainAxisSpacing: 10.0,
                          childAspectRatio: 0.65,
                        ),
                        itemBuilder: (context, index) {
                          final seriesItem = _foundSeries[index];
                          return SeriesCard(series: seriesItem);
                        },
                      );
                    }
                    else {
                      return SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: _categoryTitles.map((categoryTitle) {
                            final categorySeries = _getCategorySeries(15); // Get 15 random series per category
                            return SeriesCategorySection(
                              title: categoryTitle,
                              seriesList: categorySeries,
                            );
                          }).toList(),
                        ),
                      );
                    }
                    // else {
                    //   return SingleChildScrollView(
                    //     child: Column(
                    //       crossAxisAlignment: CrossAxisAlignment.start,
                    //       children: _categoryTitles.keys.map((categoryTitle) {
                    //         final categorySeries = _getCategorySeries(_categoryTitles[categoryTitle]!);
                    //         return SeriesCategorySection(
                    //           title: categoryTitle,
                    //           seriesList: categorySeries,
                    //         );
                    //       }).toList(),
                    //
                    //     ),
                    //   );
                    // }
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

class SeriesCategorySection extends StatelessWidget {
  final String title;
  final List<Series> seriesList;

  const SeriesCategorySection({
    Key? key,
    required this.title,
    required this.seriesList,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (seriesList.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          child: Text(
            title,
            style: const TextStyle(
              color: Color(0xff7379BA),
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 250,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: seriesList.length,
            itemBuilder: (context, index) {
              final seriesItem = seriesList[index];
              return Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: SeriesCard(series: seriesItem),
              );
            },
          ),
        ),
      ],
    );
  }
}

class SeriesCard extends StatelessWidget {
  final Series series;

  const SeriesCard({Key? key, required this.series}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final firstSeason = series.seasons.isNotEmpty ? series.seasons.first : null;
    final posterUrl = firstSeason?.seasonPoster ?? '';

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SeriesDetailScreen(series: series),
          ),
        );
      },
      child: Card(
        elevation: 10,
        color: Colors.white,
        child: Container(
          width: 150,
          // decoration: BoxDecoration(
          //   color: Colors.white,
          //   borderRadius: BorderRadius.circular(15.0),
          //   boxShadow: [
          //     BoxShadow(
          //       color: Colors.grey.withOpacity(0.2),
          //       spreadRadius: 2,
          //       blurRadius: 5,
          //       offset: const Offset(0, 3),
          //     ),
          //   ],
          // ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(15.0)),
                child: posterUrl.isNotEmpty
                    ? Image.network(
                  posterUrl,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                  const Center(child: Icon(Icons.tv, color: Colors.grey, size: 50)),
                )
                    : const Center(child: Icon(Icons.tv, color: Colors.grey, size: 50)),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  series.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class EpisodeCard extends StatelessWidget {
  final int episodeNumber;
  final String posterUrl;
  final VoidCallback onTap;

  const EpisodeCard({
    required this.episodeNumber,
    required this.posterUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(4),
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: 123,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  color: Color(0xffF5F5F5),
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
                            color: Color(0xffF5F5F5),
                            child: const Icon(Icons.error, color: Colors.black),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 4),
                  ],
                ),
              ),
            ),
            Text('Episode $episodeNumber'),
          ],
        ),
      ),
    );
  }
}

class SeasonCard extends StatelessWidget {
  final int seasonNumber;
  final String posterUrl;
  final VoidCallback onTap;

  const SeasonCard({
    required this.seasonNumber,
    required this.posterUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 200,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  posterUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Color(0xffF5F5F5),
                      child: const Icon(Icons.error, color: Colors.black),
                    );
                  },
                ),
              ),
            ),
            Text('Season $seasonNumber'),
          ],
        ),
      ),
    );
  }
}



class WatchlistActionItem {
  final String iconPath;
  final String label;
  final VoidCallback onTap;

  const WatchlistActionItem(this.iconPath, this.label, {this.onTap = _defaultAction});

  static void _defaultAction() {}
}
class WatchlistActionText extends StatelessWidget {
  final List<WatchlistActionItem>? customItems;


  const WatchlistActionText({Key? key, this.customItems}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<WatchlistActionItem> actions = customItems ?? [
      WatchlistActionItem(
        "assets/images/add-circle2.png",
        "Watchlist",
        onTap: () {
          showDialog(
            context: context,
            barrierDismissible: true,
            builder: (BuildContext context) {
              return AlertDialog(
                backgroundColor: Colors.white,
                title: const Text("Login Required"),
                content: const Text("Create Account or Login to access more features."),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Skip", style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SignInScreen(),
                        ),
                      );
                    },
                    child: const Text("Login", style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ],
              );
            },
          );
        },
      ),
      WatchlistActionItem(
          "assets/images/like.png",
          "Like",
          onTap: () {
            showDialog(
              context: context,
              barrierDismissible: true,
              builder: (BuildContext context) {
                return AlertDialog(
                  backgroundColor: Colors.white,
                  title: Text("Login Required"),
                  content: Text("Create Account or Login to access more features."),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);

                      },
                      child: Text("Skip", style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                    TextButton(
                      onPressed: () {

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignInScreen(),
                          ),
                        );
                      },
                      child: Text("Login", style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ],
                );
              },
            );
          }
      ),
      WatchlistActionItem("assets/images/dislike.png", "Dislike",
          onTap: () {
            showDialog(
              context: context,
              barrierDismissible: true,
              builder: (BuildContext context) {
                return AlertDialog(
                  backgroundColor: Colors.white,
                  title: Text("Login Required"),
                  content: Text("Create Account or Login to access more features."),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);

                      },
                      child: Text("Skip", style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                    TextButton(
                      onPressed: () {

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignInScreen(),
                          ),
                        );
                      },
                      child: Text("Login", style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ],
                );
              },
            );
          }
      ),
      WatchlistActionItem("assets/images/Frame_share.png", "Share",
          onTap: () {
            showDialog(
              context: context,
              barrierDismissible: true,
              builder: (BuildContext context) {
                return AlertDialog(
                  backgroundColor: Colors.white,
                  title: Text("Login Required"),
                  content: Text("Create Account or Login to access more features."),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);

                      },
                      child: Text("Skip", style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                    TextButton(
                      onPressed: () {

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignInScreen(),
                          ),
                        );
                      },
                      child: Text("Login", style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ],
                );
              },
            );
          }),
      WatchlistActionItem("assets/images/donate_frame.png", "Donate", onTap: () {
        showDialog(
          context: context,
          barrierDismissible: true,
          builder: (BuildContext context) {
            return AlertDialog(
              backgroundColor: Colors.white,
              title: Text("Login Required"),
              content: Text("Create Account or Login to access more features."),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);

                  },
                  child: Text("Skip", style: TextStyle(fontWeight: FontWeight.w700)),
                ),
                TextButton(
                  onPressed: () {

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SignInScreen(),
                      ),
                    );
                  },
                  child: Text("Login", style: TextStyle(fontWeight: FontWeight.w700)),
                ),
              ],
            );
          },
        );
      }),
    ];

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffE3E4F1),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: actions
            .map(
              (item) => Expanded(
            child: GestureDetector(
              onTap: item.onTap,
              child: _buildActionItem(context, item.iconPath, item.label),
            ),
          ),
        )
            .toList(),
      ),
    );
  }

  Widget _buildActionItem(BuildContext context, String icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FittedBox(
          child: Text(
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            icon,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Color(0xff7379BA),
            ),
          ),
        ),
        const SizedBox(height: 4),
        FittedBox(
          child: Text(
            label,
            style: TextStyle(
              fontSize: MediaQuery.of(context).size.width * 0.035,
              color: const Color(0xff2C2D54),
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}

class WatchlistActions extends StatelessWidget {
  final List<WatchlistActionItem>? customItems;
  final Series series; // Added the movie parameter

  const WatchlistActions({Key? key, this.customItems, required this.series}) : super(key: key);

  // New method to handle the API call
  Future<void> _addToWatchlist(BuildContext context) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    if (token == null) {
      // User is not logged in, show the login dialog
      _showLoginRequiredDialog(context);
      return;
    }

    const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/users/add-to-watchlist";

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({
          'videoType': series.videoType,
          'videoId': series.id,
        }),
      );

      if (response.statusCode == 200) {
        // Success
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Video added to watchlist successfully!')),
        );
      } else {
        // Handle API errors
        final Map<String, dynamic> errorResponse = json.decode(response.body);
        final String errorMessage = errorResponse['message'] ?? 'Failed to add to watchlist.';
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $errorMessage')),
        );
      }
    } catch (e) {
      // Handle network errors
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Network Error: $e')),
      );
    }
  }

  // Helper function to show login dialog
  void _showLoginRequiredDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text("Login Required"),
          content: Text("Create Account or Login to access more features."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Skip", style: TextStyle(fontWeight: FontWeight.w700)),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SignInScreen(),
                  ),
                );
              },
              child: Text("Login", style: TextStyle(fontWeight: FontWeight.w700)),
            ),
          ],
        );
      },
    );
  }

  //Share series
  Future<void> _shareVideo(Series serie) async {
    try {
      final String shareText = 'Check out this short video: ${serie.description}\n\n${serie.title}';
      await Share.share(shareText, subject: 'Series Video from Vindie Stream');
    } catch (e) {
      print('Error sharing video: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final actions = customItems ?? _defaultActions(context);

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffE3E4F1),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: actions
            .map(
              (item) => Expanded(
            child: GestureDetector(
              onTap: item.onTap,
              child: _buildActionItem(item.iconPath, item.label),
            ),
          ),
        )
            .toList(),
      ),
    );
  }

  Widget _buildActionItem(String icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          icon,
          width: 24,
          height: 24,
          color: const Color(0xff7379BA),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xff7379BA),
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }



  List<WatchlistActionItem> _defaultActions(BuildContext context) => [
    WatchlistActionItem(
      "assets/images/add-circle2.png",
      "Watchlist",
      onTap: () {
        // Call the new API method
        _addToWatchlist(context);
      },
    ),
    WatchlistActionItem(
      "assets/images/like.png",
      "Like",
      onTap: () {
        _showLoginRequiredDialog(context);
      },
    ),
    WatchlistActionItem(
      "assets/images/dislike.png",
      "Dislike",
      onTap: () {
        _showLoginRequiredDialog(context);
      },
    ),
    WatchlistActionItem(
      "assets/images/Frame_share.png",
      "Share",
      onTap: () {
        _shareVideo(series);
      },
    ),
    WatchlistActionItem(
      "assets/images/donate_frame.png",
      "Donate",
      onTap: () {
        _showLoginRequiredDialog(context);
      },
    ),
  ];
}

class SeriesDetailScreen extends StatefulWidget {
  final Series series;

  const SeriesDetailScreen({Key? key, required this.series}) : super(key: key);

  @override
  _SeriesDetailScreenState createState() => _SeriesDetailScreenState();
}

class _SeriesDetailScreenState extends State<SeriesDetailScreen> {
  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;
  bool isPlaying = false;
  int selectedTabIndex = 0;
  bool isSubscribed = false;
  String _message = '';

ChewieController? _chewieController;
  List<dynamic> _comments = [];
  bool _isLoadingComments = true;
  String _commentsErrorMessage = '';

 Future<void> _postComment() async {
  if (_commentController.text.isEmpty) {
    _showErrorDialog("Comment cannot be empty!");
    return;
  }

  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final String? token = prefs.getString('token');
  final String videoId = widget.series.id;
  final String commentText = _commentController.text;

  if (token == null) {
    _showLoginRequiredDialog(context);
    return;
  }

  final String apiUrl =
      "https://backend-vindie-stream.onrender.com/api/v1/videos/$videoId/add-comment";

  try {
    final response = await http
        .post(
          Uri.parse(apiUrl),
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/x-www-form-urlencoded',
          },
          body: {
            'videoType': 'series',
            'comment': commentText,
            'episodeNumber': '1',
            'seasonNumber': widget.series.seasons.isNotEmpty
                ? widget.series.seasons[0].seasonNumber.toString()
                : '1',
          },
        )
        .timeout(
          const Duration(seconds: 15),
          onTimeout: () {
            throw TimeoutException("Connection timeout. Please try again.");
          },
        );

    if (response.statusCode == 201) {
      // SUCCESS – No dialog, no snackbar
      _commentController.clear();
      await _fetchComments();
      return;
    }

    // ----------- SERVER ERROR --------------
    if (response.statusCode >= 500) {
      _showErrorDialog("Server is down. Please try again later.");
      return;
    }

    // ----------- UNAUTHORIZED ---------------
    if (response.statusCode == 401) {
      _showLoginRequiredDialog(context);
      return;
    }

    // ----------- CLIENT ERROR ---------------
    final Map<String, dynamic> errorResponse = json.decode(response.body);
    final String errorMessage =
        errorResponse['message'] ?? "Something went wrong.";

    _showErrorDialog(errorMessage);
  }
  on TimeoutException {
    _showErrorDialog("Network timeout. Please check your connection.");
  }
  on SocketException {
    _showErrorDialog("No Internet connection. Please try again.");
  }
  catch (e) {
    _showErrorDialog("An unexpected error occurred. Please try again.");
    print("Error posting comment: $e");
  }
}

  Future<void> _showErrorDialog(String message) async {
  return showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          "Error",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.red,
          ),
        ),
        content: Text(
          message,
          style: const TextStyle(fontSize: 16),
        ),
        actions: [
          TextButton(
            child: const Text(
              "OK",
              style: TextStyle(fontSize: 16),
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      );
    },
  );
}


  
  Future<void> _fetchComments() async {
    setState(() {
      _isLoadingComments = true;
      _commentsErrorMessage = '';
    });

    final String videoId = widget.series.id;
    final String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/videos/$videoId/get-comments";

    try {
      final response = await http.get(
        Uri.parse(apiUrl),
      );

      if (response.statusCode == 201) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        setState(() {
          _comments = responseBody['comments'] ?? [];
          _isLoadingComments = false;
        });
      } else {
        setState(() {
          _isLoadingComments = false;
          _commentsErrorMessage = 'Failed to load comments. Status code: ${response.statusCode}';
        });
        print('Failed to load comments. Status code: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    } catch (e) {
      setState(() {
        _isLoadingComments = false;
        _commentsErrorMessage = 'An error occurred while fetching comments: $e';
      });
      print('An error occurred while fetching comments: $e');
    }
  }


  final TextEditingController _commentController = TextEditingController();
  void _showLoginRequiredDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: const Text("Login Required"),
          content: const Text("Create an account or log in to access more features."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Skip"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginPage()));
              },
              child: const Text("Login"),
            ),
          ],
        );
      },
    );
  }

  //
  late Series currentSeries;
  String? _currentUserId;

  Future<void> _loadCreatorId() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _currentUserId = prefs.getString('creatorId');
    });
  }
  bool get isCurrentUserCreator => _currentUserId == currentSeries.creator;

  Widget _buildEditButton() {
    // Only show the edit button if the logged-in user is the movie creator
    if (isCurrentUserCreator) {
      return
      //   IconButton(
      //   icon: const Icon(Icons.edit, color: Colors.blue),
      //   onPressed: () => _showEditDialog(
      //       currentSeries.title,
      //       currentSeries.description
      //   ),
      //   tooltip: 'Edit Movie Details',
      // );
        Center(
          child: CustomActionButton(
            borderColor: Color(0xffE3E4F1),
            borderWidth: 1.0,
            text: "Edit Series" ,
            textColor: Color(0xff2C2D54),
            fontSize: 16,
            width: MediaQuery.of(context).size.width * 0.91,
            height: 39,
            backgroundColor: Colors.white,
            onPressed: () => _showEditDialog(
                currentSeries.title,
                currentSeries.description
            ),
          ),


        );
    } else {
      return const SizedBox.shrink(); // Hide the button for other users
    }
  }
  // Inside your _MovieScreenState class

  final SeriesService _seriesService = SeriesService();

  void _showEditDialog(String currentTitle, String currentDescription) {
    // 1. Controllers initialized with current values
    TextEditingController titleController = TextEditingController(text: currentTitle);
    TextEditingController descriptionController = TextEditingController(text: currentDescription);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: const Text('Edit Movie Details 🎬'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: 'Title'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: descriptionController,
                  decoration: const InputDecoration(labelText: 'Description'),
                  maxLines: 4,
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Update'),
              onPressed: () async {
                Navigator.of(context).pop(); // Close the dialog immediately

                final String newTitle = titleController.text;
                final String newDescription = descriptionController.text;

                // Call the corrected API function
                final bool success = await _seriesService.updateSeries(
                  videoId: currentSeries.id, // Pass the Movie ID
                  newTitle: newTitle,
                  newDescription: newDescription,
                );

                if (success) {
                  // SUCCESS: Manually create a new Movie object with the updated data
                  setState(() {
                    // The key is to create a new object instance using the existing data
                    // and overriding only the fields that were updated.
                    currentSeries = Series(
                      id: currentSeries.id,
                      title: newTitle,
                      description: newDescription,
                      videoType: currentSeries.videoType,
                      creator: currentSeries.creator,
                      seasons: currentSeries.seasons,
                      createdAt: currentSeries.createdAt,
                      updatedAt: DateTime.now(),
                      v: currentSeries.v,
                    );
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Movie details updated successfully! 👍')),
                  );
                } else {
                  // Failure: Show an error message
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Failed to update movie details. Please try again.')),
                  );
                }
              },
            ),
          ],
        );
      },
    );
  }

//

  void _initializeChewieController() {
    _chewieController = ChewieController(
      videoPlayerController: _controller,
      autoPlay: false,
      looping: true,
      allowFullScreen: true,
      fullScreenByDefault: false,
      allowedScreenSleep: false,
      showControls: true,
      materialProgressColors: ChewieProgressColors(
        playedColor: Colors.blue,
        handleColor: Colors.blue,
        backgroundColor: Colors.grey,
        bufferedColor: Colors.grey.shade300,
      ),
      placeholder: Container(
        color: Colors.black,
      ),
      autoInitialize: true,
      showControlsOnInitialize: true,
      customControls: const CupertinoControls(
        backgroundColor: Color.fromRGBO(0, 0, 0, 0.7),
        iconColor: Colors.white,
      ),
      // Additional options for better UX
      allowMuting: true,
      allowPlaybackSpeedChanging: true,
      playbackSpeeds: [0.5, 0.75, 1.0, 1.25, 1.5, 2.0],
    );
  }

  void _togglePlayPause() {
    if (_chewieController != null) {
      if (_chewieController!.isPlaying) {
        _chewieController!.pause();
      } else {
        _chewieController!.play();
      }
    } else {
      // Fallback to basic controller
      setState(() {
        if (_controller.value.isPlaying) {
          _controller.pause();
        } else {
          _controller.play();
        }
        isPlaying = _controller.value.isPlaying;
      });
    }
  }

  void _switchVideo(String url) async {
    // Dispose chewie controller first
    _chewieController?.dispose();
    
    await _controller.pause();
    await _controller.dispose();
    
    // Create new controller
    _controller = VideoPlayerController.networkUrl(Uri.parse(url));
    _initializeVideoPlayerFuture = _controller.initialize().then((_) {
      _initializeChewieController();
      setState(() {});
    });
    _controller.setLooping(true);
  }

  @override
  void dispose() {
    _chewieController?.dispose();
    _controller.dispose();
    _commentController.dispose();
    super.dispose();
  }

  // Add custom full-screen button
  Widget _buildFullScreenButton() {
    return Positioned(
      bottom: 10,
      right: 10,
      child: GestureDetector(
        onTap: () {
          if (_chewieController != null) {
            _chewieController!.enterFullScreen();
          }
        },
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.6),
            borderRadius: BorderRadius.circular(4),
          ),
          child: const Icon(
            Icons.fullscreen,
            color: Colors.white,
            size: 20,
          ),
        ),
      ),
    );
  }

  // Updated video player widget
  Widget _buildVideoPlayer() {
    return FutureBuilder(
      future: _initializeVideoPlayerFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return Stack(
            children: [
              SizedBox(
                height: 250,
                width: double.infinity,
                child: _chewieController != null 
                    ? Chewie(controller: _chewieController!)
                    : AspectRatio(
                        aspectRatio: _controller.value.aspectRatio,
                        child: VideoPlayer(_controller),
                      ),
              ),
              _buildFullScreenButton(),
            ],
          );
        } else {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
      },
    );
  }

  // Updated play/pause button
  Widget _buildPlayPauseButton() {
    return Center(
      child: CustomActionButton(
        text: _chewieController != null 
            ? (_chewieController!.isPlaying ? "Pause" : "Play Now")
            : (_controller.value.isPlaying ? "Pause" : "Play Now"),
        width: MediaQuery.of(context).size.width * 0.91,
        iconAssetPath: _chewieController != null
            ? (_chewieController!.isPlaying 
                ? 'assets/images/pause.png' 
                : 'assets/images/play.png')
            : (_controller.value.isPlaying
                ? 'assets/images/pause.png'
                : 'assets/images/play.png'),
        onPressed: _togglePlayPause,
      ),
    );
  }


  @override
  void initState() {
    super.initState();

    final firstEpisode = widget.series.seasons.first.episodes.first;
    _controller = VideoPlayerController.networkUrl(Uri.parse(firstEpisode.videoUrl));
    // _initializeVideoPlayerFuture = _controller.initialize();
    _initializeVideoPlayerFuture = _controller.initialize().then((_) {
      // Initialize Chewie controller after video is loaded
      _initializeChewieController();
    });


    _controller.setLooping(true);

    _loadSubscriptionStatus();
    _fetchComments();
    _addVideoView();
    //
    currentSeries = widget.series;
    _loadCreatorId();
  }

  Future<void> _loadSubscriptionStatus() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isSubscribed = prefs.getBool(widget.series.creator) ?? false;
    });
  }


  Future<void> _toggleSubscription() async {
    final prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    if (token == null) {
      setState(() {
        _message = 'Authentication token not found. Please log in again.';
      });
      return;
    }

    setState(() {
      _message = '';
    });

    try {
      final response = await http.post(
        Uri.parse('https://backend-vindie-stream.onrender.com/api/v1/users/toggle-subscription'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'creatorId': widget.series.creator}),
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final newIsSubscribed = !isSubscribed; // Assuming successful toggle

        await prefs.setBool(widget.series.creator, newIsSubscribed);

        setState(() {
          isSubscribed = newIsSubscribed;
          _message = responseBody['message'];
        });
      } else {
        final responseBody = jsonDecode(response.body);
        setState(() {
          _message = 'Failed to toggle subscription: ${responseBody['message']}';
        });
      }
    } catch (e) {
      setState(() {
        _message = 'An error occurred while toggling subscription: $e';
      });
    }
  }

  Widget _buildTabContent() {
    switch (selectedTabIndex) {
      case 0:
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ListTile(
                title: Text("Title", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                subtitle: Text(widget.series.title),
              ),
              const SizedBox(height: 10),
              ListTile(
                title: Text("Description", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                subtitle: Text(widget.series.description),
              ),
            ],
          ),
        );

      case 1:
      // Trailer Tab
        return Column(
          children: widget.series.seasons.expand((season) => season.episodes).where((episode) => episode.trailerUrl != null).map((episode) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: ElevatedButton(

                onPressed: () => _switchVideo(episode.trailerUrl!),
                child: Text('Play Trailer for Episode ${episode.episodeNumber}'),
              ),
            );
          }).toList(),
        );

      case 2:
      // Seasons Tab
        return SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: widget.series.seasons.length,
            itemBuilder: (context, index) {
              final season = widget.series.seasons[index];
              return SeasonCard(
                seasonNumber: season.seasonNumber,
                posterUrl: season.seasonPoster,
                onTap: () {
                  if (season.episodes.isNotEmpty) {
                    _switchVideo(season.episodes.first.videoUrl);
                  }
                },
              );
            },
          ),
        );

      case 3:
      // Episodes Tab
        final allEpisodes = widget.series.seasons.expand((season) => season.episodes).toList();
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 0.7,
          ),
          itemCount: allEpisodes.length,
          itemBuilder: (context, index) {
            final episode = allEpisodes[index];
            return EpisodeCard(
              episodeNumber: episode.episodeNumber,
              posterUrl: episode.episodePoster,
              onTap: () => _switchVideo(episode.videoUrl), // This is the key change
            );
          },
        );

      default:
        return Container();
    }
  }

  Widget _buildChoiceChips(List<String> options) {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.start,
        spacing: 8.0,
        children: options
            .map((option) => ChoiceChip(
          backgroundColor: Color(0xffE3E4F1),
          label: Text(option),
          selected: false,
          onSelected: (_) {},
        ))
            .toList(),
      ),
    );
  }

  Future<void> _addVideoView() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');
    final String videoId = widget.series.id;

    if (token == null) {
      print('Authentication token not found.');
      return;
    }

    final String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/videos/addVideo/$videoId";

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {'video': 'series'},
      );

      if (response.statusCode == 200) {
        print('Video view added successfully. Status Code: ${response.statusCode}');
      } else {
        print('Failed to add video view. Status Code: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    } catch (e) {
      print('An error occurred while adding video view: $e');
    }
  }

 


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          widget.series.title,
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
              _buildVideoPlayer(),
            
            const SizedBox(height: 10),
            _buildPlayPauseButton(),
            
            SizedBox(height: 15),
            Center(
              child: Expanded(
                child: ToggleButtons(
                  isSelected: List.generate(4, (index) => index == selectedTabIndex),
                  onPressed: (index) {
                    setState(() {
                      selectedTabIndex = index;
                    });
                  },
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset("assets/images/info-circle.png", width: 24, height: 24),
                          SizedBox(height: 5),
                          Text('Info'),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset("assets/images/video-circle.png", width: 24, height: 24),
                          SizedBox(height: 5),
                          Text('Trailer'),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset("assets/images/season.png", width: 24, height: 24),
                          SizedBox(height: 5),
                          Text('Seasons'),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset("assets/images/episodes.png", width: 24, height: 24),
                          SizedBox(height: 5),
                          Text('Episodes'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SpecificChannelPage(
                        creatorId: widget.series.creator,
                      ),
                    ),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image.asset('assets/images/Logo2.png', height: 50, width: 50),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Vindie Stream'),
                            const SizedBox(height: 3),
                            const Text('965K'),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        CustomActionButton(
                          text: isSubscribed ? 'Subscribed' : 'Subscribe',
                          onPressed: _toggleSubscription,
                          width: MediaQuery.of(context).size.width * 0.37,
                          backgroundColor: isSubscribed ? Color(0xff7379BA) : Colors.red,
                          height: 50,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            _buildEditButton(),
            const SizedBox(height: 10),
            if (_message.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  _message,
                  style: TextStyle(
                    color: _message.contains('success') ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            const SizedBox(height: 10),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: WatchlistActions(
                  series: widget.series,
                ),
              ),
            ),
            const SizedBox(height: 10),
            _buildTabContent(),
            const SizedBox(height: 10),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "Comments (${_comments.length})",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 10),


            _isLoadingComments
                ? const Center(child: CircularProgressIndicator())
                : _commentsErrorMessage.isNotEmpty
                ? Center(child: Text(_commentsErrorMessage, style: const TextStyle(color: Colors.red)))
                : _comments.isEmpty
                ? const Center(child: Text("No comments yet. Be the first to comment!"))
                : ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _comments.length,
              itemBuilder: (context, index) {
                final commentData = _comments[index];
                final commentText = commentData['comment'] ?? 'N/A';

                return ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.person),
                  ),
                  title: Text(
                    commentText,
                    style: const TextStyle(color: Colors.black),
                  ),
                );
              },
            ),
            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _commentController,
                      decoration: InputDecoration(
                        hintText: "Write a comment...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25.0),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade200,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.send, color: Colors.white),
                      onPressed: () {
                        _postComment();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


