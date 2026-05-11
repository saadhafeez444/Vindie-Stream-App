import 'dart:convert';
import 'dart:math';
import 'package:chewie/chewie.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:video_player/video_player.dart';
import 'package:vindie_stream/views/register_api/register.dart';

import '../../widgets/action_button.dart';
import '../../widgets/watch_list.dart';
import '../log_in/log_in.dart';
import '../shorts_screen/shorts_screen.dart' hide CustomActionButton;

List<Movie> movieFromJson(String str) =>
    List<Movie>.from(json.decode(str).map((x) => Movie.fromJson(x)));

String movieToJson(List<Movie> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Movie {
  String id;
  String title;
  String description;
  String videoType;
  String moviePoster;
  List<MovieDetails> movieDetails;
  String creator;
  String videoUrl;
  String trailerUrl;
  List<dynamic> views;
  List<dynamic> likes;
  List<dynamic> dislikes;
  List<dynamic> shares;
  DateTime createdAt;
  DateTime updatedAt;
  int v;

  Movie({
    required this.id,
    required this.title,
    required this.description,
    required this.videoType,
    required this.moviePoster,
    required this.movieDetails,
    required this.creator,
    required this.videoUrl,
    required this.trailerUrl,
    required this.views,
    required this.likes,
    required this.dislikes,
    required this.shares,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory Movie.fromJson(Map<String, dynamic> json) => Movie(
    id: json["_id"] ?? '',
    title: json["title"] ?? '',
    description: json["description"] ?? '',
    videoType: json["videoType"] ?? '',
    moviePoster: json["moviePoster"] ?? '',

    movieDetails: (json["movieDetails"] != null)
        ? List<MovieDetails>.from(
            json["movieDetails"].map((x) => MovieDetails.fromJson(x)),
          )
        : [],
    creator: json["creator"] ?? '',
    videoUrl: json["videoUrl"] ?? '',
    trailerUrl: json["trailerUrl"] ?? '',
    views: List<dynamic>.from(json["views"]?.map((x) => x) ?? []),
    likes: List<dynamic>.from(json["likes"]?.map((x) => x) ?? []),
    dislikes: List<dynamic>.from(json["dislikes"]?.map((x) => x) ?? []),
    shares: List<dynamic>.from(json["shares"]?.map((x) => x) ?? []),
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
    v: json["__v"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "description": description,
    "videoType": videoType,
    "moviePoster": moviePoster,
    "movieDetails": List<dynamic>.from(movieDetails.map((x) => x.toJson())),
    "creator": creator,
    "videoUrl": videoUrl,
    "trailerUrl": trailerUrl,
    "views": List<dynamic>.from(views.map((x) => x)),
    "likes": List<dynamic>.from(likes.map((x) => x)),
    "dislikes": List<dynamic>.from(dislikes.map((x) => x)),
    "shares": List<dynamic>.from(shares.map((x) => x)),
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
    "__v": v,
  };
}

class MovieDetails {
  String? cast;
  String? directorName; // Made nullable
  String? writerName;
  String? contentAdvisory;
  List<String> tags;
  List<String> genre;
  List<String> languages;
  String? contentRating;

  MovieDetails({
    this.cast,
    this.directorName, // Made nullable
    this.writerName,
    this.contentAdvisory,
    required this.tags,
    required this.genre,
    required this.languages,
    this.contentRating,
  });

  factory MovieDetails.fromJson(Map<String, dynamic> json) => MovieDetails(
    cast: json["cast"] as String?,
    directorName: json["directorName"] as String?, // Updated to handle null
    writerName: json["writerName"] as String?,
    contentAdvisory: json["contentAdvisory"] as String?,
    tags: List<String>.from(json["tags"]?.map((x) => x) ?? []),
    genre: List<String>.from(json["genre"]?.map((x) => x) ?? []),
    languages: List<String>.from(json["languages"]?.map((x) => x) ?? []),
    contentRating: json["contentRating"] as String?,
  );

  Map<String, dynamic> toJson() => {
    "cast": cast,
    "directorName": directorName,
    "writerName": writerName,
    "contentAdvisory": contentAdvisory,
    "tags": List<dynamic>.from(tags.map((x) => x)),
    "genre": List<dynamic>.from(genre.map((x) => x)),
    "languages": List<dynamic>.from(languages.map((x) => x)),
    "contentRating": contentRating,
  };
}

class ApiServiceMovies {
  static const String apiUrl =
      'https://backend-vindie-stream.onrender.com/api/v1/videos/movies';

  Future<List<Movie>> fetchMovies() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        // Successful API call. Decode the JSON array.
        final List<dynamic> jsonResponse = json.decode(response.body);
        return jsonResponse.map((json) => Movie.fromJson(json)).toList();
      } else {
        // Handle non-200 status codes.
        throw Exception(
          'Failed to load movies. Status code: ${response.statusCode}',
        );
      }
    } catch (e) {
      // Handle network errors or other exceptions.
      throw Exception('Failed to connect to the API: $e');
    }
  }
}


/// A class to manage the movie update API calls.
class MovieService {
  // Corrected Base URL to stop before the dynamic ID
  final String _baseUrl = 'https://backend-vindie-stream.onrender.com/api/v1/users/';
  final String _videoType = 'movie'; // Required by the API

  /// Fetches the user's token from SharedPreferences.
  Future<String?> _getToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  /// Updates the title or description of a movie.
  ///
  /// The [videoId] is used in the URL as per your API structure.
  /// [newTitle] and [newDescription] are the fields to be updated.
  // Function now returns Future<bool> because the API only returns a message.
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

class MoviesApiScreen extends StatefulWidget {
  const MoviesApiScreen({super.key});

  @override
  State<MoviesApiScreen> createState() => _MoviesApiScreenState();
}

class _MoviesApiScreenState extends State<MoviesApiScreen> {
  final ApiServiceMovies _apiService = ApiServiceMovies();
  late Future<List<Movie>> _moviesFuture;
  List<Movie> _allMovies = [];
  List<Movie> _foundMovies = [];
  final TextEditingController _searchController = TextEditingController();

  final Map<String, List<String>> _movieCategories = {
    'Top 50 Action Movies': ['Action'],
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
          .where(
            (movie) => movie.title.toLowerCase().contains(
              enteredKeyword.toLowerCase(),
            ),
          )
          .toList();
    }
    setState(() {
      _foundMovies = results;
    });
  }

  List<Movie> _getCategoryMovies(List<String> keywords) {
    final filteredMovies = _allMovies.where((movie) {
      // Check both genre and tags for the keywords
      bool matchesGenre = movie.movieDetails.any(
        (detail) => detail.genre.any(
          (g) => keywords.any((k) => g.toLowerCase().contains(k.toLowerCase())),
        ),
      );
      bool matchesTags = movie.movieDetails.any(
        (detail) => detail.tags.any(
          (t) => keywords.any((k) => t.toLowerCase().contains(k.toLowerCase())),
        ),
      );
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
                    return const Center(
                      child: CircularProgressIndicator(color: Colors.red),
                    );
                  } else if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        'Error: ${snapshot.error}',
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(
                      child: Text(
                        'No movies available.',
                        style: TextStyle(color: Colors.black),
                      ),
                    );
                  } else {
                    if (_searchController.text.isNotEmpty) {
                      return _foundMovies.isEmpty
                          ? const Center(
                              child: Text(
                                'No movies found.',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                ),
                              ),
                            )
                          : GridView.builder(
                              itemCount: _foundMovies.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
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
                            final categoryMovies = _getCategoryMovies(
                              _movieCategories[categoryTitle]!,
                            );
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

class MovieCategorySection extends StatelessWidget {
  final String title;
  final List<Movie> movies;

  const MovieCategorySection({
    super.key,
    required this.title,
    required this.movies,
  });

  @override
  Widget build(BuildContext context) {
    // Only display the category if there are movies in it.
    if (movies.isEmpty) {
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
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 260,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final movie = movies[index];
              return Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: MovieCard(movie: movie),
              );
            },
          ),
        ),
      ],
    );
  }
}

class MovieCard extends StatelessWidget {
  final Movie movie;

  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ContentDetailInfoScreenMovie(movie: movie),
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
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(15.0),
                ),
                child: movie.moviePoster.isNotEmpty
                    ? Image.network(
                        movie.moviePoster,
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.fill,
                        errorBuilder: (context, error, stackTrace) =>
                            const Center(
                              child: Icon(
                                Icons.movie,
                                color: Colors.grey,
                                size: 50,
                              ),
                            ),
                      )
                    : const Center(
                        child: Icon(Icons.movie, color: Colors.grey, size: 50),
                      ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  movie.title,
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

class ContentDetailInfoScreenMovie extends StatefulWidget {
  final Movie movie;

  const ContentDetailInfoScreenMovie({Key? key, required this.movie})
    : super(key: key);

  @override
  _ContentDetailInfoScreenMovieState createState() =>
      _ContentDetailInfoScreenMovieState();
}

class _ContentDetailInfoScreenMovieState
    extends State<ContentDetailInfoScreenMovie> {
  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;
  bool isPlaying = false;


  ChewieController? _chewieController;
  late Movie currentMovie;

  Future<void> _loadCreatorId() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _currentUserId = prefs.getString('creatorId');
    });
  }
  bool get isCurrentUserCreator => _currentUserId == currentMovie.creator;

  Widget _buildEditButton() {
    // Only show the edit button if the logged-in user is the movie creator
    if (isCurrentUserCreator) {
      return
        Center(
          child: CustomActionButton(
            borderColor: Color(0xffE3E4F1),
            borderWidth: 1.0,
            text: "Edit Movie" ,
            textColor: Color(0xff2C2D54),
            fontSize: 16,
            width: MediaQuery.of(context).size.width * 0.91,
            height: 39,
            backgroundColor: Colors.white,
            onPressed: () => _showEditDialog(
                currentMovie.title,
                currentMovie.description
            ),
          ),


      );
    } else {
      return const SizedBox.shrink(); // Hide the button for other users
    }
  }
  // Inside your _MovieScreenState class

  final MovieService _movieService = MovieService();
  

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
                final bool success = await _movieService.updateMovie(
                  videoId: currentMovie.id, // Pass the Movie ID
                  newTitle: newTitle,
                  newDescription: newDescription,
                );

                if (success) {
                  // SUCCESS: Manually create a new Movie object with the updated data
                  setState(() {
                    // The key is to create a new object instance using the existing data
                    // and overriding only the fields that were updated.
                    currentMovie = Movie(
                      id: currentMovie.id,
                      title: newTitle, // <-- Use the newly edited title
                      description: newDescription, // <-- Use the newly edited description
                      videoType: currentMovie.videoType,
                      moviePoster: currentMovie.moviePoster,
                      movieDetails: currentMovie.movieDetails,
                      creator: currentMovie.creator,
                      videoUrl: currentMovie.videoUrl,
                      trailerUrl: currentMovie.trailerUrl,
                      views: currentMovie.views,
                      likes: currentMovie.likes,
                      dislikes: currentMovie.dislikes,
                      shares: currentMovie.shares,
                      createdAt: currentMovie.createdAt,
                      updatedAt: DateTime.now(), // Optionally update the updatedAt time
                      v: currentMovie.v,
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

  
  int selectedTabIndex = 0;
  String? _currentUserId;
  bool _isSubscribed = false;
  bool _isLiked = false;
  bool _isDisliked = false;
  List<dynamic> _comments =
      []; // Use a dynamic list to hold the fetched comments
  bool _isLoadingComments = true;
  String _commentsErrorMessage = '';

  Future<void> _postComment() async {
    // Check if the text field is empty
    if (_commentController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Comment cannot be empty!')));
      return;
    }

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');
    final String videoId = widget.movie.id;
    final String commentText = _commentController.text;

    // Check if the user is authenticated
    if (token == null) {
      _showLoginRequiredDialog(context);
      return;
    }

    // The endpoint URL, with the video ID from the movie model
    final String apiUrl =
        "https://backend-vindie-stream.onrender.com/api/v1/videos/$videoId/add-comment";

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {'videoType': 'movie', 'comment': commentText},
      );

      if (response.statusCode == 201) {
        // Success! Clear the text field and update the UI
        _commentController.clear();
        // You can add logic here to fetch the new comment and add it to your list
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Comment added successfully!')),
        );
        print(
          'Comment added successfully. Status Code: ${response.statusCode}',
        );
        await _fetchComments();
      } else {
        // Handle API errors
        final Map<String, dynamic> errorResponse = json.decode(response.body);
        final String errorMessage =
            errorResponse['message'] ?? 'Failed to post comment.';
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $errorMessage')));
        print('Failed to post comment. Status Code: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    } catch (e) {
      // Handle network or other exceptions
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('An error occurred: $e')));
      print('An error occurred while posting comment: $e');
    }
  }

  Future<void> _fetchComments() async {
    setState(() {
      _isLoadingComments = true;
      _commentsErrorMessage = '';
    });

    final String videoId = widget.movie.id;
    final String apiUrl =
        "https://backend-vindie-stream.onrender.com/api/v1/videos/$videoId/get-comments";

    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 201) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        setState(() {
          _comments = responseBody['comments'] ?? [];
          _isLoadingComments = false;
        });
      } else {
        setState(() {
          _isLoadingComments = false;
          _commentsErrorMessage =
              'Failed to load comments. Status code: ${response.statusCode}';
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

  Future<void> _addVideoView() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');
    final String videoId = widget.movie.id;

    if (token == null) {
      print('Authentication token not found.');
      return;
    }

    final String apiUrl =
        "https://backend-vindie-stream.onrender.com/api/v1/videos/addVideo/$videoId";

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {'video': 'movie'},
      );

      if (response.statusCode == 200) {
        print(
          'Video view added successfully. Status Code: ${response.statusCode}',
        );
      } else {
        print('Failed to add video view. Status Code: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    } catch (e) {
      print('An error occurred while adding video view: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.movie.videoUrl),
    );
    // _initializeVideoPlayerFuture = _controller.initialize();
     _initializeVideoPlayerFuture = _controller.initialize().then((_) {
      // Initialize Chewie controller after video is loaded
      _initializeChewieController();
    });
    _controller.setLooping(true);
    _fetchComments();
    _loadUserStatus();
    _addVideoView();
    //
    currentMovie = widget.movie;
    _loadCreatorId();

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


//


  Future<void> _deleteComment(String commentId) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    if (token == null) {
      _showLoginRequiredDialog(context);
      return;
    }

    // The endpoint URL, dynamically including the comment ID
    final String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/videos/$commentId/delete-comment";

    try {
      final response = await http.delete(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        // Success! Show confirmation and refresh the comment list
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Comment deleted successfully!')),
        );
        // Immediately refresh the list of comments from the backend
        await _fetchComments();
      } else {
        // Handle API errors
        final Map<String, dynamic> errorResponse = json.decode(response.body);
        final String errorMessage = errorResponse['message'] ?? 'Failed to delete comment.';
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $errorMessage')),
        );
        print('Failed to delete comment. Status Code: ${response.statusCode}');
      }
    } catch (e) {
      // Handle network or other exceptions
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('An error occurred: $e')),
      );
      print('An error occurred while deleting the comment: $e');
    }
  }
  Future<void> _showDeleteConfirmationDialog(String commentId) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // User must tap a button to dismiss
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Comment'),
          content: const Text('Are you sure you want to delete this comment?'),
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
                _deleteComment(commentId); // Call the delete function
              },
            ),
          ],
        );
      },
    );
  }
  Future<void> _loadUserStatus() async {
    final prefs = await SharedPreferences.getInstance();
    // Load the user's ID that was saved as 'creatorId'
    _currentUserId = prefs.getString('creatorId');

    if (_currentUserId != null) {
      _loadSubscriptionStatus(widget.movie.creator);
      _checkLikeDislikeStatus();
    }
  }

  void _checkLikeDislikeStatus() {
    if (_currentUserId != null) {
      setState(() {
        _isLiked = widget.movie.likes.any(
          (like) => like['_id'] == _currentUserId,
        );
        _isDisliked = widget.movie.dislikes.any(
          (dislike) => dislike['_id'] == _currentUserId,
        );
      });
    }
  }

  Future<void> _loadSubscriptionStatus(String creatorId) async {
    if (_currentUserId != null) {
      final prefs = await SharedPreferences.getInstance();
      final isSubscribed = prefs.getBool('isSubscribed_$creatorId') ?? false;
      setState(() {
        _isSubscribed = isSubscribed;
      });
    }
  }

  Future<void> _toggleSubscription(String creatorId) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    if (token == null || _currentUserId == null) {
      _showLoginRequiredDialog(context);
      return;
    }

    setState(() {
      _isSubscribed = !_isSubscribed;
    });

    try {
      final response = await http.post(
        Uri.parse(
          'https://backend-vindie-stream.onrender.com/api/v1/users/toggle-subscription',
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'creatorId': creatorId}),
      );

      if (response.statusCode != 200) {
        setState(() {
          _isSubscribed = !_isSubscribed;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to toggle subscription.')),
        );
      }
    } catch (e) {
      setState(() {
        _isSubscribed = !_isSubscribed;
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('An error occurred.')));
    }
  }

  Future<void> _likeVideo() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    if (token == null || _currentUserId == null) {
      _showLoginRequiredDialog(context);
      return;
    }

    setState(() {
      _isLiked = !_isLiked;
      _isDisliked = false;
      if (_isLiked) {
        widget.movie.likes.add({'_id': _currentUserId});
        widget.movie.dislikes.removeWhere(
          (dislike) => dislike['_id'] == _currentUserId,
        );
      } else {
        widget.movie.likes.removeWhere((like) => like['_id'] == _currentUserId);
      }
    });

    final String apiUrl =
        "https://backend-vindie-stream.onrender.com/api/v1/videos/${widget.movie.id}/like";

    try {
      final http.Response response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': 'Bearer $token',
        },
        body: {'videoType': 'movie'},
      );

      if (response.statusCode != 200) {
        setState(() {
          _isLiked = !_isLiked;
          _checkLikeDislikeStatus();
        });
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Failed to like video.')));
      }
    } catch (e) {
      setState(() {
        _isLiked = !_isLiked;
        _checkLikeDislikeStatus();
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('An error occurred.')));
    }
  }

  Future<void> _dislikeVideo() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    if (token == null || _currentUserId == null) {
      _showLoginRequiredDialog(context);
      return;
    }

    setState(() {
      _isDisliked = !_isDisliked;
      _isLiked = false;
      if (_isDisliked) {
        widget.movie.dislikes.add({'_id': _currentUserId});
        widget.movie.likes.removeWhere((like) => like['_id'] == _currentUserId);
      } else {
        widget.movie.dislikes.removeWhere(
          (dislike) => dislike['_id'] == _currentUserId,
        );
      }
    });

    final String apiUrl =
        "https://backend-vindie-stream.onrender.com/api/v1/videos/${widget.movie.id}/dislike";

    try {
      final http.Response response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': 'Bearer $token',
        },
        body: {'videoType': 'movie'},
      );

      if (response.statusCode != 200) {
        setState(() {
          _isDisliked = !_isDisliked;
          _checkLikeDislikeStatus();
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to dislike video.')),
        );
      }
    } catch (e) {
      setState(() {
        _isDisliked = !_isDisliked;
        _checkLikeDislikeStatus();
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('An error occurred.')));
    }
  }

  Future<void> _addToWatchlist(BuildContext context) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    if (token == null) {
      _showLoginRequiredDialog(context);
      return;
    }

    const String apiUrl =
        "https://backend-vindie-stream.onrender.com/api/v1/users/add-to-watchlist";

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({
          'videoType': widget.movie.videoType,
          'videoId': widget.movie.id,
        }),
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Video added to watchlist successfully!'),
          ),
        );
      } else {
        final Map<String, dynamic> errorResponse = json.decode(response.body);
        final String errorMessage =
            errorResponse['message'] ?? 'Failed to add to watchlist.';
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $errorMessage')));
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Network Error: $e')));
    }
  }

  Future<void> _shareVideo() async {
    try {
      final String shareText =
          'Check out this short video: ${widget.movie.description}\n\n${widget.movie.videoUrl}';
      await Share.share(shareText, subject: 'Short Video from Vindie Stream');
    } catch (e) {
      print('Error sharing video: $e');
    }
  }

  void _showLoginRequiredDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: const Text("Login Required"),
          content: const Text(
            "Create an account or log in to access more features.",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Skip"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => SignInScreen()),
                );
              },
              child: const Text("Login"),
            ),
          ],
        );
      },
    );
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
                title: Text(
                  "Title",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                subtitle: Text(widget.movie.title),
              ),
              SizedBox(height: 10),
              ListTile(
                title: Text(
                  "Description",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                subtitle: Text(widget.movie.description),
              ),
              const SizedBox(height: 10),
              ListTile(
                title: const Text(
                  'Cast',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                subtitle: Text(widget.movie.movieDetails.first.cast!),
              ),
              const SizedBox(height: 10),
              ListTile(
                title: const Text(
                  'Director',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                subtitle: Text(widget.movie.movieDetails.first.directorName!),
              ),
              const SizedBox(height: 10),
              ListTile(
                title: const Text(
                  'Writer',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                subtitle: Text(widget.movie.movieDetails.first.writerName!),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Genres',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _buildChoiceChips(widget.movie.movieDetails.first.genre),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Languages',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _buildChoiceChips(
                  widget.movie.movieDetails.first.languages,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Tags',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _buildChoiceChips(widget.movie.movieDetails.first.tags),
              ),
            ],
          ),
        );

      case 1:
        // Trailer Tab
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: ElevatedButton(
                onPressed: () => _switchVideo(widget.movie.trailerUrl),
                child: Text('Play Trailer'),
              ),
            ),
          ],
        );

      case 2:
        // Movie Tab
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: ElevatedButton(
                onPressed: () => _switchVideo(widget.movie.videoUrl),
                child: Text('Play Movie'),
              ),
            ),
          ],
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
            .map(
              (option) => ChoiceChip(
                backgroundColor: Color(0xffE3E4F1),
                label: Text(option),
                selected: false,
                onSelected: (_) {},
              ),
            )
            .toList(),
      ),
    );
  }

  // Placeholder for the comment controller
  final TextEditingController _commentController = TextEditingController();

  // Update the FutureBuilder section in your build method:
  Widget _buildVideoPlayer() {
    return FutureBuilder(
      future: _initializeVideoPlayerFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return SizedBox(
            height: 250,
            width: double.infinity,
            child: _chewieController != null 
                ? Chewie(controller: _chewieController!)
                : AspectRatio(
                    aspectRatio: _controller.value.aspectRatio,
                    child: VideoPlayer(_controller),
                  ),
          );
        } else {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
      },
    );
  }

  // Update the play/pause button to work with both controllers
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
  Widget build(BuildContext context) {
    final List<WatchlistActionItem> actions = [
      WatchlistActionItem(
        "assets/images/add-circle2.png",
        "Watchlist",
        onTap: () => _addToWatchlist(context),
      ),
      WatchlistActionItem(
        "assets/images/like.png",
        "Like",
        onTap: _likeVideo,
        iconColor: _isLiked ? Colors.blue : const Color(0xff7379BA),
      ),
      WatchlistActionItem(
        "assets/images/dislike.png",
        "Dislike",
        onTap: _dislikeVideo,
        iconColor: _isDisliked ? Colors.blue : const Color(0xff7379BA),
      ),
      WatchlistActionItem(
        "assets/images/Frame_share.png",
        "Share",
        onTap: _shareVideo,
      ),
      WatchlistActionItem(
        "assets/images/donate_frame.png",
        "Donate",
        onTap: () {
          _showLoginRequiredDialog(context);
        },
      ),
    ];
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          widget.movie.title,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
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
            
            const SizedBox(height: 15),
            buildToggleButtons(),
        

            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          SpecificChannelPage(creatorId: widget.movie.creator),
                    ),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image.asset(
                          'assets/images/Logo2.png',
                          height: 50,
                          width: 50,
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Text(widget.movie.movieDetails.writerName ?? 'Vindie Stream'),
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
                          text: _isSubscribed ? 'Subscribed' : 'Subscribe',
                          onPressed: () =>
                              _toggleSubscription(widget.movie.creator),
                          width: MediaQuery.of(context).size.width * 0.33,
                          backgroundColor: _isSubscribed
                              ? const Color(0xff7379BA)
                              : Colors.red,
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
            SizedBox(height: 10,),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: WatchlistActions(actions: actions),
              ),
            ),
            const SizedBox(height: 10),
            _buildTabContent(),
            const SizedBox(
              height: 10,
            ), // A little spacing before the comments section
            // Start of the new Comments Section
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

            // Display the comments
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
                final String commentText = commentData['comment'] ?? 'N/A';
                final String commentUserId = commentData['userId'] ?? '';
                final String commentId = commentData['_id'] ?? ''; // <--- Get the comment ID

                // Check if the comment belongs to the logged-in user
                final bool isUserComment = _currentUserId != null && _currentUserId == commentUserId;

                return ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.person),
                  ),
                  title: Text(
                    commentText,
                    style: const TextStyle(color: Colors.black),
                  ),
                  trailing: isUserComment
                      ? IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      // Call the confirmation dialog, passing the comment ID
                      if (commentId.isNotEmpty) {
                        _showDeleteConfirmationDialog(commentId);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Error: Comment ID not found.')),
                        );
                      }
                    },
                  )
                      : null, // No action button for other users' comments
                );
              },
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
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
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20.0,
                          vertical: 10.0,
                        ),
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

  Widget buildToggleButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: List.generate(3, (index) {
            final isSelected = selectedTabIndex == index;
            final iconPaths = [
              "assets/images/info-circle.png",
              "assets/images/video-circle.png",
              "assets/images/season.png",
            ];
            final labels = ["Info", "Trailer", "Movie"];

            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectedTabIndex = index;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xffEBEBF5)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(iconPaths[index], width: 24, height: 24),
                      const SizedBox(height: 5),
                      Text(
                        labels[index],
                        style: TextStyle(
                          color: isSelected ? Colors.black : Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
