import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vindie_stream/views/profile_screen/profile_screen_widget.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../../model/movies_model_class.dart';
import '../../widgets/Donation.dart';
import '../../widgets/action_button.dart';
import '../../widgets/logged_in_widget.dart';
import '../../widgets/watch_list.dart';
import 'package:vindie_stream/views/watchlist_detail_screen_api/watchlist_detail_screen_api.dart';
import '../log_in/log_in.dart';
import '../movie_profile_detail_screen/movies_profile_detail_screen.dart';
import '../movies_api_screen/movies_api_screen.dart';
import '../my_profile_screen_light.dart';
import '../series_profile_detail_screen/series_profile_detail_screen.dart';
import '../short_profile_detail_screen/short_profile_detail_screen.dart';
// Book Details nested model
class BookDetail {
  final String cast;
  final String writerName;
  final String contentAdvisory;
  final List<String> tags;
  final List<String> genre;
  final List<String> languages;
  final String contentRating;

  BookDetail({
    required this.cast,
    required this.writerName,
    required this.contentAdvisory,
    required this.tags,
    required this.genre,
    required this.languages,
    required this.contentRating,
  });

  factory BookDetail.fromJson(Map<String, dynamic> json) {
    return BookDetail(
      // Use null-aware operator (??) to provide a default empty string
      // if the value is null, preventing the 'Null is not a subtype of String' error.
      cast: json['cast'] as String? ?? '', 
      writerName: json['writerName'] as String? ?? '',
      contentAdvisory: json['contentAdvisory'] as String? ?? '',
      tags: List<String>.from(json['tags'] as List? ?? []),
      genre: List<String>.from(json['genre'] as List? ?? []),
      languages: List<String>.from(json['languages'] as List? ?? []),
      contentRating: json['contentRating'] as String? ?? '',
    );
  }
}

// Main Book Item model
class BookItem {
  final String id;
  final String title;
  final String description;
  final String bookPoster; // Unique to books (URL of the cover/poster)
  final String bookUrl;    // Unique to books (URL of the actual book file/viewer)
  final String creator;
  final List<BookDetail> bookDetails; // Changed from movieDetails

  // Omitted fields like views, likes, dislikes, shares for brevity
  // but you can add them if needed, making sure to handle nulls.

  BookItem({
    required this.id,
    required this.title,
    required this.description,
    required this.bookPoster,
    required this.bookUrl,
    required this.creator,
    required this.bookDetails,
  });

  factory BookItem.fromJson(Map<String, dynamic> json) {
    // Process bookDetails list safely
    final List<dynamic> detailsJson = json['bookDetails'] as List<dynamic>? ?? [];
    final List<BookDetail> details = detailsJson
        .map((detail) => BookDetail.fromJson(detail as Map<String, dynamic>))
        .toList();

    return BookItem(
      id: json['_id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      bookPoster: json['bookPoster'] as String? ?? '', // Safe null handling
      bookUrl: json['bookUrl'] as String? ?? '',       // Safe null handling
      creator: json['creator'] as String? ?? '',
      bookDetails: details,
    );
  }
}


class ShortItem {
  final String id;
  final String description;
  final String videoType;
  final String videoUrl;
  final String creator;
  final List<dynamic> views;
  final List<dynamic> likes;
  final List<dynamic> dislikes;
  final List<dynamic> shares;
  final List<dynamic> comments;

  ShortItem({
    required this.id,
    required this.description,
    required this.videoType,
    required this.videoUrl,
    required this.creator,
    required this.views,
    required this.likes,
    required this.dislikes,
    required this.shares,
    required this.comments,
  });

  // Factory constructor for deserialization
  factory ShortItem.fromJson(Map<String, dynamic> json) {
    return ShortItem(
      id: json['_id'] ?? '',
      description: json['description'] ?? '',
      videoType: json['videoType'] ?? '',
      videoUrl: json['videoUrl'] ?? '',
      creator: json['creator'] ?? '',
      views: json['views'] ?? [],
      likes: json['likes'] ?? [],
      dislikes: json['dislikes'] ?? [],
      shares: json['shares'] ?? [],
      comments: json['comments'] ?? [],
    );
  }

  /// Creates a copy of this ShortItem but with the given fields
  /// replaced with the new values.
  ShortItem copyWith({
    String? id,
    String? description,
    String? videoType,
    String? videoUrl,
    String? creator,
    List<dynamic>? views,
    List<dynamic>? likes,
    List<dynamic>? dislikes,
    List<dynamic>? shares,
    List<dynamic>? comments,
  }) {
    return ShortItem(
      id: id ?? this.id,
      description: description ?? this.description,
      videoType: videoType ?? this.videoType,
      videoUrl: videoUrl ?? this.videoUrl,
      creator: creator ?? this.creator,
      views: views ?? this.views,
      likes: likes ?? this.likes,
      dislikes: dislikes ?? this.dislikes,
      shares: shares ?? this.shares,
      comments: comments ?? this.comments,
    );
  }
}
class Episode {
  final int episodeNumber;
  final String? episodePoster;
  final String videoUrl;
  final List<dynamic> episodeDetails;
  final List<dynamic> views;
  final List<dynamic> likes;
  final List<dynamic> dislikes;
  final List<dynamic> shares;

  Episode({
    required this.episodeNumber,
    this.episodePoster,
    required this.videoUrl,
    required this.episodeDetails,
    required this.views,
    required this.likes,
    required this.dislikes,
    required this.shares,
  });

  factory Episode.fromJson(Map<String, dynamic> json) => Episode(
    episodeNumber: json["episodeNumber"] ?? 0,
    episodePoster: json["episodePoster"],
    videoUrl: json["videoUrl"] ?? '',
    episodeDetails: json["episodeDetails"] ?? [],
    views: json["views"] ?? [],
    likes: json["likes"] ?? [],
    dislikes: json["dislikes"] ?? [],
    shares: json["shares"] ?? [],
  );
}

class Season {
  final int seasonNumber;
  final String? seasonPoster;
  final List<Episode> episodes;

  Season({
    required this.seasonNumber,
    this.seasonPoster,
    required this.episodes,
  });

  factory Season.fromJson(Map<String, dynamic> json) => Season(
    seasonNumber: json["seasonNumber"] ?? 0,
    seasonPoster: json["seasonPoster"],
    episodes: (json["episodes"] as List?)
        ?.map((e) => Episode.fromJson(e))
        .toList() ?? [],
  );

}


class SeriesItem {
  final String id;
  final String title;
  final String description;
  final String videoType;
  final String creator;
  final List<Season> seasons;

  SeriesItem({
    required this.id,
    required this.title,
    required this.description,
    required this.videoType,
    required this.creator,
    required this.seasons,
  });

  factory SeriesItem.fromJson(Map<String, dynamic> json) => SeriesItem(
    id: json["_id"] ?? '',
    title: json["title"] ?? '',
    description: json["description"] ?? '',
    videoType: json["videoType"] ?? '',
    creator: json["creator"] ?? '',
    seasons: (json["seasons"] as List?)
        ?.map((s) => Season.fromJson(s))
        .toList() ?? [],
  );
}

class MovieDetails {
  final String? cast;
  final String? directorName;
  final String? writerName;
  final String? contentAdvisory;
  final List<dynamic> tags;
  final List<dynamic> genre;
  final List<dynamic> languages;
  final String? contentRating;

  MovieDetails({
    this.cast,
    this.directorName,
    this.writerName,
    this.contentAdvisory,
    required this.tags,
    required this.genre,
    required this.languages,
    this.contentRating,
  });

  factory MovieDetails.fromJson(Map<String, dynamic> json) {
    return MovieDetails(
      cast: json['cast'],
      directorName: json['directorName'],
      writerName: json['writerName'],
      contentAdvisory: json['contentAdvisory'],
      tags: json['tags'] ?? [],
      genre: json['genre'] ?? [],
      languages: json['languages'] ?? [],
      contentRating: json['contentRating'],
    );
  }
}
class ContentItem {
  final String id;
  final String title;
  final String description;
  final String videoType; 
  final String moviePoster;
  final List<MovieDetails> movieDetails;
  final String creator;
  final String videoUrl; 
  final String? trailerUrl;
  final List<dynamic> comments; 
  final List<dynamic> views;
  final List<dynamic> likes;
  final List<dynamic> dislikes; 
  final List<dynamic> shares;
  final String createdAt; 
  final String updatedAt; 
  final int v; 

  ContentItem({
    required this.id,
    required this.title,
    required this.description,
    required this.videoType,
    required this.moviePoster,
    required this.movieDetails,
    required this.creator,
    required this.videoUrl,
    this.trailerUrl,
    required this.comments,
    required this.views,
    required this.likes,
    required this.dislikes,
    required this.shares,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory ContentItem.fromJson(Map<String, dynamic> json) {
    var movieDetailsList = json['movieDetails'] as List? ?? [];
    List<MovieDetails> details = movieDetailsList
        .map((i) => MovieDetails.fromJson(i))
        .toList();

    return ContentItem(
      id: json['_id'],
      title: json['title'],
      description: json['description'],
      videoType: json['videoType'],
      moviePoster: json['moviePoster'],
      movieDetails: details,
      creator: json['creator'],
      videoUrl: json['videoUrl'],
      trailerUrl: json['trailerUrl'],
      comments: json['comments'] ?? [],
      views: json['views'] ?? [],
      likes: json['likes'] ?? [],
      dislikes: json['dislikes'] ?? [],
      shares: json['shares'] ?? [],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      v: json['__v'] ?? 0, 
    );
  }
}


class UserProfile {
  final String id;
  final String fullName;
  final String email;
  final String bio;
  final int subscribers;
  final List<dynamic> subscribed;
  final List<dynamic> views;
  final List<dynamic> likes;
  final List<dynamic> dislikes;
  final List<dynamic> shares;
  final List<WatchlistItem> watchlist;
  final String? profileImg;

  UserProfile({
    required this.id,
    required this.fullName,
    required this.email,
    required this.bio,
    required this.subscribers,
    required this.subscribed,
    required this.views,
    required this.likes,
    required this.dislikes,
    required this.shares,
    required this.watchlist,
    required this.profileImg,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['_id'] ?? '',
      fullName: json['fullName'] ?? '',
      email: json['email'] ?? '',
      profileImg: json['profileImg'],
      bio: json['bio'] ?? '',
      subscribers: json['subscribers'] ?? 0,
      subscribed: json['subscribed'] ?? [],
      views: json['views'] ?? [],
      likes: json['likes'] ?? [],
      dislikes: json['dislikes'] ?? [],
      shares: json['shares'] ?? [],
      watchlist: (json['watchlist'] as List?)
          ?.map((item) => WatchlistItem.fromJson(item))
          .toList() ?? [],
    );
  }
}

class WatchlistItem {
  final String videoId;
  final String videoType;

  WatchlistItem({
    required this.videoId,
    required this.videoType,
  });

  factory WatchlistItem.fromJson(Map<String, dynamic> json) {

    final videoIdRaw = json['videoId'];
    final String videoId = videoIdRaw?.toString() ?? '';

    return WatchlistItem(
      videoId: videoId,
      videoType: json['videoType'] ?? '',
    );
  }
}




class ProfileService {
  final String _baseUrl = 'https://backend-vindie-stream.onrender.com/api/v1/users/';
  final String _videoType = 'movie';
  final String _seriesType = 'series';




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

    final String url = '$_baseUrl$videoId/update';

    final Map<String, dynamic> body = {
    
      'videoId': videoId,
      'videoType': _seriesType,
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
          'Authorization': 'Bearer $token', 
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
      
        final responseBody = jsonDecode(response.body);
       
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
  Future<String?> _getToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }
  Future<bool> updateMovie({
    required String videoId,
    String? newTitle,
    String? newDescription,
  }) async {
    final token = await _getToken();

    if (token == null) {
      print('Error: Auth token not found.');
      return false;
    }

    final String url = '$_baseUrl$videoId/update';
    final Map<String, dynamic> body = {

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
          'Authorization': 'Bearer $token', 
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
      
        final responseBody = jsonDecode(response.body);
       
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

  Future<Map<String, dynamic>> fetchUserProfile() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');
    if (token == null) {
      throw Exception('Authentication token not found. Please log in.');
    }
    const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/users/profile";
  try {
    final http.Response response = await http.get(
      Uri.parse(apiUrl),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer $token',
      },
    );
    
    if (response.statusCode == 200) {
      final Map<String, dynamic> responseBody = jsonDecode(response.body);
      final userJson = responseBody['user'] as Map<String, dynamic>? ?? {};
      final contentJson = responseBody['content'] as Map<String, dynamic>? ?? {};

      final userProfile = UserProfile.fromJson(userJson);

      final List<ContentItem> movies = (contentJson['movies'] as List?)
          ?.map((item) => ContentItem.fromJson(item))
          .toList() ?? [];

      final List<ShortItem> shorts = (contentJson['shorts'] as List?)
          ?.map((item) => ShortItem.fromJson(item)) 
          .toList() ?? [];

      // *** CORRECTED SECTION FOR BOOKS ***
      final List<BookItem> books = (contentJson['books'] as List?)
          ?.map((item) => BookItem.fromJson(item)) // <-- Use the new BookItem model
          .toList() ?? [];
      // **********************************

      final List<SeriesItem> series = (contentJson['series'] as List?)
          ?.map((item) => SeriesItem.fromJson(item))
          .toList() ?? [];

      return {
        'user': userProfile,
        'movies': movies,
        'shorts': shorts,
        'watchlist': userProfile.watchlist,
        'books': books, // 'books' now contains a List<BookItem>
        'series': series,
      };
    } else {
      final Map<String, dynamic> errorBody = jsonDecode(response.body);
      throw Exception(
          'Failed to load profile. Status: ${response.statusCode}. Error: ${errorBody['message']}');
    }
  } catch (e) {
    // If e is already an Exception, re-throw it, otherwise wrap it.
    if (e is Exception) {
      throw Exception('An error occurred while fetching profile: $e');
    }
    rethrow;
  }
    // const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/users/profile";
    // try {
    //   final http.Response response = await http.get(
    //     Uri.parse(apiUrl),
    //     headers: <String, String>{
    //       'Content-Type': 'application/json; charset=UTF-8',
    //       'Authorization': 'Bearer $token',
    //     },

    //   );
    //   if (response.statusCode == 200) {
    //     final Map<String, dynamic> responseBody = jsonDecode(response.body);
    //     final userJson = responseBody['user'] as Map<String, dynamic>? ?? {};
    //     final contentJson = responseBody['content'] as Map<String, dynamic>? ?? {};

    //     final userProfile = UserProfile.fromJson(userJson);

    //     final List<ContentItem> movies = (contentJson['movies'] as List?)
    //         ?.map((item) => ContentItem.fromJson(item))
    //         .toList() ?? [];

    //     final List<ShortItem> shorts = (contentJson['shorts'] as List?)
    //         ?.map((item) => ShortItem.fromJson(item)) 
    //         .toList() ?? [];

    //     final List<ContentItem> books = (contentJson['books'] as List?)
    //         ?.map((item) => ContentItem.fromJson(item))
    //         .toList() ?? [];

    //     final List<SeriesItem> series = (contentJson['series'] as List?)
    //         ?.map((item) => SeriesItem.fromJson(item))
    //         .toList() ?? [];

    //     return {
    //       'user': userProfile,
    //       'movies': movies,
    //       'shorts': shorts,
    //       'watchlist': userProfile.watchlist,
    //       'books': books,
    //       'series': series,
    //     };
    //   } else {
    //     final Map<String, dynamic> errorBody = jsonDecode(response.body);
    //     throw Exception(
    //         'Failed to load profile. Status: ${response.statusCode}. Error: ${errorBody['message']}');
    //   }
    // } catch (e) {
    //   throw Exception('An error occurred while fetching profile: $e');
    // }
  }

  Future<ContentItem?> fetchContentById(String videoId) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');
    if (token == null) return null;

    // Assuming the general content detail endpoint uses the ID in the path
    final String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/content/$videoId";

    try {
      final http.Response response = await http.get(
        Uri.parse(apiUrl),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',

          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);

        // Safely extract the content JSON (assuming it might be direct or nested)
        final contentJson = responseBody['content'] as Map<String, dynamic>?
            ?? responseBody['data'] as Map<String, dynamic>?
            ?? responseBody;

        return ContentItem.fromJson(contentJson);
      }
    } catch (e) {
      print('Error fetching content ID $videoId: $e');
    }
    return null;
  }



}





class ProfileScreenLight extends StatefulWidget {
  const ProfileScreenLight({super.key});


  @override
  State<ProfileScreenLight> createState() => _ProfileScreenLightState();
}

class _ProfileScreenLightState extends State<ProfileScreenLight> {
  @override
  void initState() {
    super.initState();
    _fetchProfileData();
  }

  bool _isLoading = true;
  String? _errorMessage;
  UserProfile? _userProfile;

  final List<ContentItem> _moviesList = [];
// ⚠️ CHANGE 1: Update list types
  final List<ShortItem> _shortsList = [];
  final List<SeriesItem> _seriesList = [];
  final List<BookItem> _booksList = [];
  final List<ContentItem> _watchlistList = [];

  Future<void> _fetchProfileData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final profileService = ProfileService();
      final data = await profileService.fetchUserProfile();
      _moviesList.clear();
      _shortsList.clear();
      _seriesList.clear();
      _booksList.clear();
      _watchlistList.clear();
      final Map<String, ContentItem> contentMap = {};

      final List<ContentItem> fetchedMovies = data['movies'] as List<ContentItem>;
      final List<ShortItem> fetchedShorts = data['shorts'] as List<ShortItem>;
      final List<SeriesItem> fetchedSeries = data['series'] as List<SeriesItem>;
      final List<BookItem> fetchedBooks = data['books'] as List<BookItem>;

      void processAndMapContent(List<ContentItem> items, List<ContentItem> destinationList) {
        destinationList.addAll(items);
        for (var item in items) {
          contentMap[item.id] = item;
        }
      }

      void processMoviesAndBooks(List<ContentItem> items, List<ContentItem> destinationList) {
        destinationList.addAll(items);
        for (var item in items) {
          contentMap[item.id] = item; 
        }
      }
      processAndMapContent(fetchedMovies, _moviesList);
      _booksList.addAll(fetchedBooks);
      _shortsList.addAll(fetchedShorts);
      _seriesList.addAll(fetchedSeries);
      final fetchedWatchlist = (data['watchlist'] as List<WatchlistItem>? ?? []);
      final List<String> missingContentIds = [];

      for (var watchlistEntry in fetchedWatchlist) {
        final videoId = watchlistEntry.videoId;
        if (videoId.isNotEmpty) {
          if (contentMap.containsKey(videoId)) {
            _watchlistList.add(contentMap[videoId]!);
          } else {
            missingContentIds.add(videoId);
          }
        }
      }
      if (missingContentIds.isNotEmpty) {
        final futures = missingContentIds.map((id) => profileService.fetchContentById(id)).toList();
        final List<ContentItem?> fetchedMissingItems = await Future.wait(futures);
        for (var item in fetchedMissingItems) {
          if (item != null) {
            _watchlistList.add(item);
          }
        }
      }

      setState(() {
        _userProfile = data['user'];
        _isLoading = false;
      });

    } catch (e) {
      if (e.toString().contains('Authentication token not found')) {
        setState(() {
          _errorMessage = 'AUTHENTICATION_REQUIRED';
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = e.toString();
          _isLoading = false;
        });
      }
    }
  }



  Future<void> _deleteVideo(String videoId, String type, String category) async {
    try {
      // 1. Call the service layer function (assuming deleteVideo handles token/API call)
      final response = await deleteVideo(videoId, type);

      if (response['success'] == true) {
        setState(() {
          // 2. Determine the list and use the correct type and property for removal
          if (category == 'Movies') {
            // Movies and Books still use ContentItem
            _moviesList.removeWhere((item) => item.id == videoId);
          } else if (category == 'Books') {
            _booksList.removeWhere((item) => item.id == videoId);
          }

          // ⚠️ CRITICAL CHANGE: Handle Series (List<SeriesItem>)
          else if (category == 'Series') {
            // SeriesItem has an 'id' property directly (based on the model structure)
            _seriesList.removeWhere((item) => item.id == videoId);
          }

          // ⚠️ CRITICAL CHANGE: Handle Shorts (List<ShortItem>)
          else if (category == 'Shorts') {
            // ShortItem has an 'id' property directly
            _shortsList.removeWhere((item) => item.id == videoId);
          }

          // No need for 'listToUpdate' variable anymore, which was causing the type mismatch.
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(response['message'] ?? 'Video deleted successfully!')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Deletion failed: ${e.toString().replaceAll('Exception: ', '')}')),
        );
      }
    }
  }
  Future<void> deleteAccount() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    if (token == null) {

      print('No token found. User is not authenticated.');
      return;
    }

    const String apiUrl = 'https://backend-vindie-stream.onrender.com/api/v1/auth/delete-account';

    try {
      final response = await http.delete(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {

        await prefs.clear();

      } else {

        print('Failed to delete account. Status code: ${response.statusCode}');
        print('Response body: ${response.body}');

      }
    } catch (e) {

      print('An error occurred while deleting the account: $e');

    }
  }
  Future<void> _showDeleteConfirmationDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Account Deletion'),
          content: const SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text('Are you sure you want to delete your account?'),
                Text('This action cannot be undone.'),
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
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
              onPressed: () {
                Navigator.of(context).pop(); // Dismiss the dialog
                deleteAccount(); // Call the delete function
              },
            ),
          ],
        );
      },
    );
  }
  void showSupportBottomSheet(BuildContext context, {required Function(double) onDonate}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return SupportBottomSheet(onDonate: onDonate);
      },
    );
  }
  Future<void> logout() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('creatorId');
    await prefs.remove('token');
    await prefs.remove('refreshToken');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Padding(
            padding: const EdgeInsets.only(left: 9.0),
            child: Container(
              padding: EdgeInsets.all(14),
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: Color(0xffE3E4F1),
              ),
              child: Center(
                child: Image.asset(
                  'assets/images/arrow-left_3.png',
                  width: 26,
                  height: 26,
                  color: Color(0xff2C2D54),
                ),
              ),
            ),
          ),
        ),
        actions: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () async {
                  await logout();
                },
                icon: Icon(Icons.logout, color: Colors.red),
              ),

              IconButton(
                onPressed: () {
                  _showDeleteConfirmationDialog();
                },
                icon: Icon(Icons.delete_forever, color: Colors.red), // A more fitting icon
              ),
            ],
          ),
        ],
        centerTitle: true,
        title: Text("Profile" , style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Color(0xff2C2D54)
        ),),
      ),
      body: _getBody(context),
    );
  }

  Widget _getBody(BuildContext context) {
    if (_isLoading) {
      return Center(child: CircularProgressIndicator());
    }
    if (_errorMessage == 'AUTHENTICATION_REQUIRED') {
      return const NotLoggedInWidget();
    }

    if (_errorMessage != null) {
      return Center(
        child: Text(
          _errorMessage!,
          style: TextStyle(color: Colors.red),
          textAlign: TextAlign.center,
        ),
      );
    }

    final user = _userProfile!;
    final String viewsCount = user.views.length.toString();
    final String likesCount = user.likes.length.toString();
    final String sharesCount = user.shares.length.toString();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: CircleAvatar(
              radius: 75,
              backgroundImage: user.profileImg != null
                  ? NetworkImage(user.profileImg!)
                  : null,
              child: user.profileImg == null
                  ? Image.asset('assets/images/Logo_center.png', width: 150, height: 150)
                  : null,
            ),
          ),
          SizedBox(height: 7,),
          Center(
            child: Text(user.fullName, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Color(0xff2C2D54)),),),
          SizedBox(height: 7,),
          Center(
            child: Text(user.email, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Color(0xff7379BA)),),),
          SizedBox(height: 7,),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),

              child: Text(
                textAlign: TextAlign.center,
                user.bio,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: Color(0xff7379BA)),),
            ),),
          SizedBox(height: 15),
          Center(
            child: CustomActionButton(
              borderColor: Color(0xffE3E4F1),
              borderWidth: 1.0,
              text: "Edit Profile" ,
              textColor: Color(0xff2C2D54),
              fontSize: 16,
              width: MediaQuery.of(context).size.width * 0.91,
              height: 39,
              backgroundColor: Colors.white,
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => MyProfileScreenLight(
                  userProfile: _userProfile,
                  onProfileUpdated: _fetchProfileData,
                )));
              },
            ),
          ),
          SizedBox(height: 10,),
          Center(
            child: Container(
              width: MediaQuery.of(context).size.width * 0.91,

              child: WatchlistActionText(
                customItems: [

                  WatchlistActionItem("${user.subscribers}", "Subscribers"),
                  WatchlistActionItem(viewsCount, "Views"),
                  WatchlistActionItem(likesCount, "Likes"),
                  WatchlistActionItem(sharesCount, "Shares"),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              CustomActionButton(
                text: "Watchlist",
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => WatchlistScreen()));
                },
                width: MediaQuery.of(context).size.width * 0.45,
                textColor: Colors.white,
                fontSize: 16,
                height: 49,
              ),
              CustomActionButton(
                text: "Donate",
                onPressed: () {
                  showSupportBottomSheet(context, onDonate: (amount) {
                    print("User donated \$${amount}");
                  });
                },
                width: MediaQuery.of(context).size.width * 0.45,
                textColor: Colors.white,
                fontSize: 16,
                height: 49,
              ),
            ],
          ),
          SizedBox(height: 25,),
       
          MovieTabGridView(
            isSearching: false,
            searchResults: [],
            movieCategoryMap: {
              'Series': _seriesList,
              'Movies': _moviesList,
              'Shorts': _shortsList,
              'Books': _booksList,


            },
    
            onVideoDeleted: _deleteVideo,
          ),
         
         
          SizedBox(height: 75,)
        ],
      ),
    );
  }
}



Future<Map<String, dynamic>> deleteVideo(
    String videoId, String videoType) async {

  final String apiUrl =
      'https://backend-vindie-stream.onrender.com/api/v1/videos/$videoId/delete';
  final Uri uri = Uri.parse(apiUrl);

  final Map<String, String> body = {
    'videoType': videoType,
  };

  try {
    final response = await http.delete(
      uri,
      headers: {
       
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: body,
    );

    if (response.statusCode == 200) {
 
      return json.decode(response.body);
    } else {
   
      final responseBody = json.decode(response.body);
      final String message = responseBody['message'] ??
          'Failed to delete video with status ${response.statusCode}';
      throw Exception(message);
    }
  } catch (e) {
 
    throw Exception('An error occurred during video deletion: $e');
  }
}


class WatchlistActionItem {
  final String iconPath;
  final String label;
  final VoidCallback? onTap;

  WatchlistActionItem(this.iconPath, this.label, {this.onTap});
}

class WatchlistActionText extends StatelessWidget {
  final List<WatchlistActionItem>? customItems;

  const WatchlistActionText({Key? key, this.customItems}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    final List<WatchlistActionItem> actions = customItems ?? [
      WatchlistActionItem("assets/images/add-circle2.png", "Watchlist", onTap: () => _showLoginRequiredDialog(context)),
      WatchlistActionItem("assets/images/like.png", "Like", onTap: () => _showLoginRequiredDialog(context)),
      WatchlistActionItem("assets/images/dislike.png", "Dislike", onTap: () => _showLoginRequiredDialog(context)),
      WatchlistActionItem("assets/images/Frame_share.png", "Share", onTap: () => _showLoginRequiredDialog(context)),
      WatchlistActionItem("assets/images/donate_frame.png", "Donate", onTap: () => _showLoginRequiredDialog(context)),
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

  void _showLoginRequiredDialog(BuildContext context) {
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
              onPressed: () => Navigator.pop(context),
              child: const Text("Skip", style: TextStyle(fontWeight: FontWeight.w700)),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => SignInScreen()));
              },
              child: const Text("Login", style: TextStyle(fontWeight: FontWeight.w700)),
            ),
          ],
        );
      },
    );
  }

  Widget _buildActionItem(BuildContext context, String icon, String label) {

    bool isImagePath = icon.contains('/');

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FittedBox(
          child: isImagePath
              ? Image.asset(icon, width: 24, height: 24)
              : Text(
            icon,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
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



class MovieTabGridView extends StatefulWidget {

  final Map<String, List<dynamic>> movieCategoryMap;
  final bool isSearching;
  final List<dynamic> searchResults; 
  final Future<void> Function(String videoId, String videoType, String category) onVideoDeleted;


  const MovieTabGridView({
    Key? key,
    required this.movieCategoryMap,
    required this.isSearching,
    required this.searchResults,
    required this.onVideoDeleted,
  }) : super(key: key);

  @override
  State<MovieTabGridView> createState() => _MovieTabGridViewState();
}

class _MovieTabGridViewState extends State<MovieTabGridView> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late List<String> categories;

  @override
  void initState() {
    super.initState();
    categories = widget.movieCategoryMap.keys.toList();
    _tabController = TabController(length: categories.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedCategory = categories[_tabController.index];
    // movieList is List<dynamic> containing ContentItem, ShortItem, SeriesItem, or BookItem
    final movieList = widget.isSearching
        ? widget.searchResults
        : widget.movieCategoryMap[selectedCategory]!;

    const fallbackImageUrl = 'https://images.unsplash.com/photo-1616530940355-351fabd9524b?q=80&w=435&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: SizedBox(
            width: double.infinity,
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              indicatorColor: const Color(0xff7379BA),
              labelColor: const Color(0xff7379BA),
              unselectedLabelColor: Colors.grey,
              onTap: (_) => setState(() {}),
              tabs: categories.map((category) => Tab(text: category)).toList(),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: SizedBox(
            width: MediaQuery.of(context).size.width * 0.91,
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: movieList.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.70,
              ),
              itemBuilder: (context, index) {
                final item = movieList[index]; // item is dynamic

                String videoId = '';
                String title = 'Untitled';
                String? posterUrl; // Unified variable for poster/cover URL
                final currentCategory = categories[_tabController.index];
                String videoType = ''; // Used for the deletion API call

                // ⚠️ Runtime Type Checking and Property Extraction
                if (item is ContentItem) {
                  // Used for Movies/Series/Watchlist (if ContentItem is used for that)
                  videoId = item.id;
                  title = item.title;
                  posterUrl = item.moviePoster;
                } else if (item is SeriesItem) {
                  // Used for Series
                  videoId = item.id;
                  title = item.title;
                  posterUrl = item.seasons.isNotEmpty ? item.seasons.first.seasonPoster : null;
                } else if (item is ShortItem) {
                  // Used for Shorts
                  videoId = item.id;
                  title = item.description.isNotEmpty ? item.description : 'Short Video';
                  posterUrl = null; // Shorts don't have a poster in your model
                } else if (item is BookItem) { // <-- ADDED LOGIC FOR BOOKS
                  // Used for Books
                  videoId = item.id;
                  title = item.title;
                  posterUrl = item.bookPoster; // <-- Use bookPoster field
                } else {
                  // Safety check: Skip rendering if item type is unknown
                  return const SizedBox.shrink();
                }

                // Determine videoType based on the active tab for the deletion API call
                if (currentCategory == 'Movies') {
                  videoType = 'movie';
                } else if (currentCategory == 'Series') {
                  videoType = 'series';
                } else if (currentCategory == 'Shorts') {
                  videoType = 'short';
                } else {
                  // Books/Watchlist are not handled by the general video update/delete API
                  videoType = '';
                }

                // Determine final image URL
                final imageUrl = (posterUrl != null && posterUrl.isNotEmpty)
                    ? posterUrl
                    : fallbackImageUrl;

                return Stack(
                  children: [
                    GestureDetector(
                      onTap: () {
                        if (currentCategory == 'Movies') {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => MoviesProfileDetailScreen(
                            movie: item,
                            onVideoDeleted: widget.onVideoDeleted,
                            category: 'Movies',
                          )));
                        } else if (currentCategory == 'Series') {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => SeriesProfileDetailScreen(
                            series: item,
                            category: 'Series',
                            onVideoDeleted: widget.onVideoDeleted,
                          )));
                        } else if (currentCategory == 'Shorts') {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => ShortProfileDetailScreen(
                            shortItem: item,
                            onVideoDeleted: widget.onVideoDeleted,
                            category: 'Shorts',
                          )));
                        } else if (currentCategory == 'Books') { 
                          // Navigator.push(context, MaterialPageRoute(builder: (context) => BookProfileDetailScreen(
                          //   book: item as BookItem, 
                          //   onBookDeleted: (id, category) {
                       
                          //   },
                          //   category: 'Books',
                          // )));
                        }
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          imageUrl,
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.fill,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.grey[300],
                              child: const Icon(Icons.error),
                            );
                          },
                        ),
                      ),
                    ),
                    // Display Title at the bottom
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: const BorderRadius.vertical(
                            bottom: Radius.circular(8),
                          ),
                        ),
                        child: Text(
                          title,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    // The deletion button logic is commented out in your original code.
                    // If you enable it, `videoType.isNotEmpty` will prevent it from
                    // showing for 'Books' since we set `videoType = ''` for books.
                  ],
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}