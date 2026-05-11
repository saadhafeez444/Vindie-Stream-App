import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:video_player/video_player.dart';

import '../../widgets/action_button.dart';
import '../log_in/log_in.dart';
import '../profile_screen/profile_screen_light.dart';
import '../register_api/register.dart';
import '../shorts_screen/shorts_screen.dart' hide CustomActionButton;

class SeriesProfileDetailScreen extends StatefulWidget {
  final SeriesItem series;
  final String category;
  final Future<void> Function(String videoId, String videoType, String category) onVideoDeleted;

  const SeriesProfileDetailScreen({Key? key, required this.series , required this.category,
  required this.onVideoDeleted}) : super(key: key);

  @override
  _SeriesProfileDetailScreenState createState() => _SeriesProfileDetailScreenState();
}

class _SeriesProfileDetailScreenState extends State<SeriesProfileDetailScreen> {
  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;
  bool isPlaying = false;
  int selectedTabIndex = 0;
  bool isSubscribed = false;
  String _message = '';

  List<dynamic> _comments = [];
  bool _isLoadingComments = true;
  String _commentsErrorMessage = '';

//
  Future<void> _showMovieDeleteConfirmationDialog(BuildContext context, SeriesItem currentMovie) async {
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

  Future<void> _postComment() async {
    // Check if the text field is empty
    if (_commentController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Comment cannot be empty!')),
      );
      return;
    }

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');
    final String videoId = widget.series.id;
    final String commentText = _commentController.text;

    // Check if the user is authenticated
    if (token == null) {
      _showLoginRequiredDialog(context);
      return;
    }

    // The endpoint URL, with the video ID from the movie model
    final String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/videos/$videoId/add-comment";

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'videoType': 'series',
          'comment': commentText,
        },
      );

      if (response.statusCode == 201) {
        // Success! Clear the text field and update the UI
        _commentController.clear();
        // You can add logic here to fetch the new comment and add it to your list
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Comment added successfully!')),

        );
        print('Comment added successfully. Status Code: ${response.statusCode}');
        await _fetchComments();
      } else {
        // Handle API errors
        final Map<String, dynamic> errorResponse = json.decode(response.body);
        final String errorMessage = errorResponse['message'] ?? 'Failed to post comment.';
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $errorMessage')),
        );
        print('Failed to post comment. Status Code: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    } catch (e) {

      // Handle network or other exceptions
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('An error occurred: $e')),
      );
      print('An error occurred while posting comment: $e');
    }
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
  late SeriesItem currentSeries;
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

  final ProfileService _seriesService = ProfileService();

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
                    currentSeries = SeriesItem(
                      id: currentSeries.id,
                      title: newTitle,
                      description: newDescription,
                      videoType: currentSeries.videoType,
                      creator: currentSeries.creator,
                      seasons: currentSeries.seasons,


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

  @override
  void initState() {
    super.initState();

    final firstEpisode = widget.series.seasons.first.episodes.first;
    _controller = VideoPlayerController.networkUrl(Uri.parse(firstEpisode.videoUrl));
    _initializeVideoPlayerFuture = _controller.initialize();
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
    _controller.play(); // Auto-play the new video
    setState(() {
      isPlaying = true;
    });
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
          children: widget.series.seasons.expand((season) => season.episodes).where((episode) => episode.videoUrl != null).map((episode) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: ElevatedButton(

                onPressed: () => _switchVideo(episode.videoUrl),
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
                posterUrl: season.seasonPoster!,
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
              posterUrl: episode.episodePoster!,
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
  void dispose() {
    _controller.dispose();
    _commentController.dispose();
    super.dispose();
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
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                }
              },
            ),
            SizedBox(height: 10),
            Center(
              child: CustomActionButton(
                text: isPlaying ? "Pause" : "Play Now",
                width: MediaQuery.of(context).size.width * 0.91,
                iconAssetPath: isPlaying ? 'assets/images/pause.png' : 'assets/images/play.png',
                onPressed: _togglePlayPause,
              ),
            ),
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
            Center(
              child: CustomActionButton(
                borderColor: Color(0xffE3E4F1),
                borderWidth: 1.0,
                text: "Delete Series" ,
                textColor: Colors.white,
                fontSize: 16,
                width: MediaQuery.of(context).size.width * 0.91,
                height: 39,
                backgroundColor: Color(0xff7379BA),
                onPressed: () =>_showMovieDeleteConfirmationDialog(context, widget.series),
              ),

            ),
            SizedBox(height: 10,),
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

class SeriesCard extends StatelessWidget {
  final SeriesItem series;
  final String category; // ⚠️ CRITICAL: Must be passed for the delete function
  final Future<void> Function(String videoId, String videoType, String category) onVideoDeleted;

  const SeriesCard({Key? key, required this.series, required this.category, // Require the category
    required this.onVideoDeleted,}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    final firstSeason = series.seasons.isNotEmpty ? series.seasons.first : null;
    final posterUrl = firstSeason?.seasonPoster ?? '';

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SeriesProfileDetailScreen(series: series, category: 'Series', onVideoDeleted:
          onVideoDeleted,),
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
// Your existing classes: WatchlistActionItem
class WatchlistActions extends StatelessWidget {
  final List<WatchlistActionItem>? customItems;
  final SeriesItem series; // Added the movie parameter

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
  Future<void> _shareVideo(SeriesItem serie) async {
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