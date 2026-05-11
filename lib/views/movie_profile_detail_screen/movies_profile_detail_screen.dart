import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:video_player/video_player.dart';
import 'package:vindie_stream/views/profile_screen/profile_screen_light.dart' hide WatchlistActionItem;
import 'package:vindie_stream/views/shorts_screen/shorts_screen.dart' hide CustomActionButton;
import '../../widgets/action_button.dart';
import '../../widgets/watch_list.dart';
import '../log_in/log_in.dart';

class MoviesProfileDetailScreen extends StatefulWidget {
  final ContentItem movie;
  final String category;
  final Future<void> Function(String videoId, String videoType, String category) onVideoDeleted;

  const MoviesProfileDetailScreen({Key? key, required this.movie, required this.onVideoDeleted, required this.category})
      : super(key: key);

  @override
  _MoviesProfileDetailScreenState createState() =>
      _MoviesProfileDetailScreenState();
}

class _MoviesProfileDetailScreenState
    extends State<MoviesProfileDetailScreen> {
  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;
  bool isPlaying = false;

//
  Future<void> _showMovieDeleteConfirmationDialog(BuildContext context, ContentItem currentMovie) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Confirm Deletion'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text('Are you sure you want to delete "${currentMovie.title}"?'),
                const Text('This action cannot be undone.'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Dismiss the dialog
              },
            ),
            TextButton(
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
              onPressed: () async {
                Navigator.of(dialogContext).pop(); // Dismiss the dialog

                try {
                  // 🚀 CALLING THE DELETE FUNCTION
                  await widget.onVideoDeleted(
                    currentMovie.id,         // Maps to videoId
                    currentMovie.videoType,  // Maps to videoType
                    widget.category,                // Maps to category (passed to this screen)
                  );

                  // 🎉 Successfully deleted. Navigate back two steps:
                  // 1. Detail Screen -> 2. Movie Tab/Grid View
                  Navigator.of(context).pop();

                } catch (e) {
                  // Handle deletion errors here (e.g., show a SnackBar)
                  print('Error during deletion: $e');
                }
              },
            ),
          ],
        );
      },
    );
  }
  //

  late ContentItem currentMovie;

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

  final ProfileService _movieService = ProfileService();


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
                    currentMovie = ContentItem(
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
                      comments: currentMovie.comments,// Optionally update the updatedAt time
                      v: currentMovie.v,
                      updatedAt: DateTime.now().toString(),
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
    _initializeVideoPlayerFuture = _controller.initialize();
    _controller.setLooping(true);
    _fetchComments();
    _loadUserStatus();
    _addVideoView();
    //
    currentMovie = widget.movie;
    _loadCreatorId();

  }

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

  void _togglePlayPause() {
    setState(() {
      if (_controller.value.isPlaying) {
        _controller.pause();
      } else {
        _controller.play();
      }
      isPlaying = _controller.value.isPlaying;
    });
  }

  void _switchVideo(String url) async {
    await _controller.pause();
    setState(() {
      isPlaying = false;
    });
    await _controller.dispose();
    _controller = VideoPlayerController.networkUrl(Uri.parse(url));
    _initializeVideoPlayerFuture = _controller.initialize();
    _controller.setLooping(true);
    await _initializeVideoPlayerFuture;
    setState(() {});
  }

  @override
  void dispose() {
    _controller.dispose();
    _commentController.dispose();
    super.dispose();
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
                onPressed: () => _switchVideo(widget.movie.trailerUrl!),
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

  Widget _buildChoiceChips(List<dynamic> options) {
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
            FutureBuilder(
              future: _initializeVideoPlayerFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done) {
                  return SizedBox(
                    height: 250,
                    width: double.infinity,
                    child: AspectRatio(
                      aspectRatio: _controller.value.aspectRatio,
                      child: VideoPlayer(_controller),
                    ),
                  );
                } else {
                  return const Center(child: CircularProgressIndicator());
                }
              },
            ),
            const SizedBox(height: 10),
            Center(
              child: CustomActionButton(
                text: _controller.value.isPlaying ? "Pause" : "Play Now",
                width: MediaQuery.of(context).size.width * 0.91,
                iconAssetPath: _controller.value.isPlaying
                    ? 'assets/images/pause.png'
                    : 'assets/images/play.png',
                onPressed: _togglePlayPause,
              ),
            ),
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
            child: CustomActionButton(
              borderColor: Color(0xffE3E4F1),
              borderWidth: 1.0,
              text: "Delete Movie" ,
              textColor: Colors.white,
              fontSize: 16,
              width: MediaQuery.of(context).size.width * 0.91,
              height: 39,
              backgroundColor: Color(0xff7379BA),
              onPressed: () =>_showMovieDeleteConfirmationDialog(context, widget.movie),
            ),


          ),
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