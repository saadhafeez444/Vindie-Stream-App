import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:video_player/video_player.dart';
import 'dart:convert';
import 'package:share_plus/share_plus.dart';

import '../profile_screen/profile_screen_light.dart';


class ShortProfileDetailScreen extends StatefulWidget {
  // 1. Accept a single ShortItem via the constructor
  final ShortItem shortItem;
  final String category;
  final Future<void> Function(String videoId, String videoType, String category) onVideoDeleted;

  const ShortProfileDetailScreen({Key? key, required this.shortItem, required this.category,
  required this.onVideoDeleted}) : super(key: key);

  @override
  State<ShortProfileDetailScreen> createState() => _ShortProfileDetailScreenState();
}

class _ShortProfileDetailScreenState extends State<ShortProfileDetailScreen> {
  // Use a nullable ShortItem to hold the state, initialized with the widget's item
  ShortItem? _short;
  bool _isLoading = true; // Use this for video controller initialization
  String _errorMessage = '';
  String? _currentUserId;

  VideoPlayerController? _videoController;

  bool _isSubscribed = false;
  String? _message;
  String? _displayedCreatorId;


  //
  Future<void> _showMovieDeleteConfirmationDialog(BuildContext context, ShortItem currentMovie) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Confirm Deletion'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text('Are you sure you want to delete this Short?'),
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

  @override
  void initState() {
    super.initState();
    _short = widget.shortItem; // Initialize the state with the passed item
    _initializeVideo();
    _getCurrentUserAndSubscription();
  }

  Future<void> _getCurrentUserAndSubscription() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    _currentUserId = prefs.getString('creatorId');

    // Only load subscription status if we have a short to reference
    if (_short != null) {
      await _loadSubscriptionStatus(_short!.creator);
    }
  }

  // New function for single video initialization
  Future<void> _initializeVideo() async {
    if (_short == null) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Video item is missing.';
      });
      return;
    }

    final controller = VideoPlayerController.networkUrl(Uri.parse(_short!.videoUrl));

    try {
      await controller.initialize();
      controller.setLooping(true); // Short videos are often looped
      await controller.play();
      _trackView(_short!.id);

      setState(() {
        _videoController = controller;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Failed to load video: $e';
      });
    }
  }

  Future<void> _loadSubscriptionStatus(String creatorId) async {
    final prefs = await SharedPreferences.getInstance();
    // Assuming 'isSubscribed_' key is correct
    final isSubscribed = prefs.getBool('isSubscribed_$creatorId') ?? false;
    setState(() {
      _isSubscribed = isSubscribed;
    });
  }

  Future<void> _toggleSubscription(String creatorId) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    if (token == null) {
      setState(() {
        _message = 'Authentication token not found. Please log in again.';
      });
      return;
    }

    // Instantly toggle the subscription status
    setState(() {
      _isSubscribed = !_isSubscribed;
      _message = null;
      _displayedCreatorId = creatorId;
    });

    try {
      final response = await http.post(
        Uri.parse('https://backend-vindie-stream.onrender.com/api/v1/users/toggle-subscription'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'creatorId': creatorId}),
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final newIsSubscribed = !responseBody['message'].contains('unsubscribed');
        await prefs.setBool('isSubscribed_$creatorId', newIsSubscribed);
      } else {
        final responseBody = jsonDecode(response.body);
        setState(() {
          _isSubscribed = !_isSubscribed; // Revert the change
          _message = 'Failed to toggle subscription: ${responseBody['message']}';
        });
      }
    } catch (e) {
      setState(() {
        _isSubscribed = !_isSubscribed; // Revert the change
        _message = 'An error occurred while toggling subscription: $e';
      });
    }
  }

  Future<void> _likeVideo(String videoId) async {
    if (_short == null || _currentUserId == null) return;

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    if (token == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Authentication token not found. Please log in.')),
      );
      return;
    }

    final String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/videos/$videoId/like";

    // Instant UI update
    setState(() {
      final short = _short!;
      final isLiked = short.likes.any((like) => like['_id'] == _currentUserId);
      final isDisliked = short.dislikes.any((dislike) => dislike['_id'] == _currentUserId);

      // Create new lists immutably
      List<dynamic> newDislikes = List.from(short.dislikes);
      List<dynamic> newLikes = List.from(short.likes);

      if (isDisliked) {
        newDislikes.removeWhere((dislike) => dislike['_id'] == _currentUserId);
      }

      if (isLiked) {
        newLikes.removeWhere((like) => like['_id'] == _currentUserId);
      } else {
        newLikes.add({'_id': _currentUserId, 'likedAt': DateTime.now().toIso8601String()});
      }

      _short = short.copyWith(likes: newLikes, dislikes: newDislikes);
    });

    try {
      final http.Response response = await http.post(
        Uri.parse(apiUrl),
        headers: <String, String>{
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': 'Bearer $token',
        },
        body: {'videoType': 'short'},
      );

      if (response.statusCode != 200) {
        // Revert the UI change on failure
        setState(() {
          _short = widget.shortItem; // A quick way to revert to the initial state on failure
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to like video. Status: ${response.statusCode}')),
        );
      }
    } catch (e) {
      // Revert the UI change on error
      setState(() {
        _short = widget.shortItem; // Revert
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('An error occurred while liking the video: $e', )),
      );
    }
  }

  Future<void> _dislikeVideo(String videoId) async {
    if (_short == null || _currentUserId == null) return;

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    if (token == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Authentication token or user ID not found. Please log in.')),
      );
      return;
    }

    final String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/videos/$videoId/dislike";

    // Instant UI update
    setState(() {
      final short = _short!;
      final isLiked = short.likes.any((like) => like['_id'] == _currentUserId);
      final isDisliked = short.dislikes.any((dislike) => dislike['_id'] == _currentUserId);

      // Create new lists immutably
      List<dynamic> newDislikes = List.from(short.dislikes);
      List<dynamic> newLikes = List.from(short.likes);

      if (isLiked) {
        newLikes.removeWhere((like) => like['_id'] == _currentUserId);
      }

      if (isDisliked) {
        newDislikes.removeWhere((dislike) => dislike['_id'] == _currentUserId);
      } else {
        newDislikes.add({'_id': _currentUserId, 'dislikedAt': DateTime.now().toIso8601String()});
      }

      _short = short.copyWith(likes: newLikes, dislikes: newDislikes);
    });

    try {
      final http.Response response = await http.post(
        Uri.parse(apiUrl),
        headers: <String, String>{
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': 'Bearer $token',
        },
        body: {'videoType': 'short'},
      );

      if (response.statusCode != 200) {
        // Revert the UI change on failure
        setState(() {
          _short = widget.shortItem; // Revert
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to dislike video. Status: ${response.statusCode}')),
        );
      }
    } catch (e) {
      // Revert the UI change on error
      setState(() {
        _short = widget.shortItem; // Revert
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('An error occurred while disliking the video: $e')),
      );
    }
  }

  Future<void> _trackView(String videoId) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    if (token == null) {
      print('Authentication token not found. Cannot track view.');
      return;
    }

    try {
      final String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/videos/$videoId/track-view";
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'videoType': 'short'}),
      );

      if (response.statusCode == 200) {
        print('View tracked successfully for video: $videoId');
      } else {
        print('Failed to track view for video: $videoId. Status: ${response.statusCode}');
      }
    } catch (e) {
      print('An error occurred while tracking view: $e');
    }
  }

  Future<void> _shareVideo(ShortItem short) async {
    try {
      final String shareText = 'Check out this short video: ${short.description}\n\n${short.videoUrl}';
      await Share.share(shareText, subject: 'Short Video from Vindie Stream');
    } catch (e) {
      print('Error sharing video: $e');
    }
  }

  // --- Dispose ---

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  // --- Build Method ---

  @override
  Widget build(BuildContext context) {
    if (_short == null || _videoController == null || _isLoading) {
      return Scaffold(
        body: Center(
          child: _errorMessage.isNotEmpty
              ? Text(_errorMessage, style: const TextStyle(color: Colors.red))
              : const CircularProgressIndicator(),
        ),
      );
    }

    final short = _short!;
    final controller = _videoController!;

    final isLiked = _currentUserId != null && short.likes.any((like) => like['_id'] == _currentUserId);
    final isDisliked = _currentUserId != null && short.dislikes.any((dislike) => dislike['_id'] == _currentUserId);


    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // Video Player
          GestureDetector(
            onTap: () {
              if (controller.value.isPlaying) {
                controller.pause();
              } else {
                controller.play();
              }
              setState(() {});
            },
            child: SizedBox.expand(
              child: FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: controller.value.size.width,
                  height: controller.value.size.height,
                  child: VideoPlayer(controller),
                ),
              ),
            ),
          ),

          // Play/Pause Icon Overlay
          if (!controller.value.isPlaying)
            GestureDetector(
              onTap : () {
                if (controller.value.isPlaying) {
                  controller.pause();
                } else {
                  controller.play();
                }
                setState(() {});
              },
              child: const Center(
                child: Icon(
                  Icons.play_arrow,
                  size: 80.0,
                  color: Colors.white70,
                ),
              ),
            ),

          // Action Buttons (Likes, Dislikes, Share, Edit)
          Positioned(
            bottom: 156,
            right: 16,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _IconButtonWithCount(
                  items: short.likes,
                  onTap: () => _likeVideo(short.id),
                  icon: isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                  color: isLiked ? Colors.blue : Colors.white,
                ),
                const SizedBox(height: 16),
                _IconButtonWithCount(
                  items: short.dislikes,
                  onTap: () => _dislikeVideo(short.id),
                  icon: isDisliked ? Icons.thumb_down : Icons.thumb_down_outlined,
                  color: isDisliked ? Colors.red : Colors.white,
                ),
                const SizedBox(height: 16),
                _IconButtonWithCount(
                  items: short.shares,
                  onTap: () => _shareVideo(short),
                  icon: Icons.share,
                ),
                if (_currentUserId != null && short.creator == _currentUserId)
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: GestureDetector(
                      onTap: () => _showEditDescriptionDialog(short),
                      child: const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.edit, size: 30, color: Colors.blue),
                          SizedBox(height: 5),
                          Text('Edit', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: GestureDetector(
                      onTap: () =>_showMovieDeleteConfirmationDialog(context, widget.shortItem),
                      child: const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.delete, size: 30, color: Colors.blue),
                          SizedBox(height: 5),
                          Text('Delete', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Creator Info and Subscribe Button
          Positioned(
            bottom: 81,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Assuming SpecificChannelPage and NavigationScreen are defined elsewhere
                GestureDetector(
                  onTap: (){
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (context) => SpecificChannelPage(
                    //       creatorId: short.creatorId,
                    //     ),
                    //   ),
                    // );
                  },
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(Icons.account_circle, color: Colors.white, size: 50),
                      SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Vindie Stream', style: TextStyle(color: Colors.white)), // Replace with actual creator name
                          SizedBox(height: 3),
                          Text('965K', style: TextStyle(color: Colors.white)), // Replace with actual subscriber count
                        ],
                      ),
                    ],
                  ),
                ),
                // Assuming CustomActionButton is a defined widget
                // CustomActionButton(
                //   text: _isSubscribed ? 'Subscribed' : 'Subscribe',
                //   onPressed: () => _toggleSubscription(short.creatorId),
                //   width: MediaQuery.of(context).size.width * 0.37,
                //   backgroundColor: _isSubscribed ? const Color(0xff7379BA) : Colors.red,
                //   height: 50,
                // ),
              ],
            ),
          ),

          // Divider
          const Positioned(
            bottom: 71,
            left: 16,
            right: 16,
            child: SizedBox(
              width: double.infinity,
              child: Divider(
                color: Colors.white,
                height: 2,
              ),
            ),
          ),

          // Description
          Positioned(
            bottom: 24,
            left: 16,
            right: 100,
            child: Text(
              short.description,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: const TextStyle(color: Colors.white, fontSize: 16, shadows: [Shadow(color: Colors.black, blurRadius: 4.0)]),
            ),
          ),

          // Back Button
          Positioned(
            top: 24,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap : (){
                    Navigator.of(context).pop(); // Use pop() to go back
                    // Navigator.push(context, MaterialPageRoute(builder: (context) => NavigationScreen()));
                  },
                  child: const Center(
                    child: Icon(Icons.arrow_back, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- Helper Widgets and Dialogs ---

  Widget _IconButtonWithCount({
    required List<dynamic> items,
    VoidCallback? onTap,
    required IconData icon,
    Color color = Colors.white,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 30,
            color: color,
          ),
          const SizedBox(height: 5),
          Text(
            items.length.toString(),
            style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }


  // Assuming VideoUpdateService is available
  final _videoService = null; // Replace with actual VideoUpdateService() if available

  void _showEditDescriptionDialog(ShortItem short) {
    if (_videoService == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('VideoUpdateService not available.')),
      );
      return;
    }

    TextEditingController descriptionController =
    TextEditingController(text: short.description);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Edit Short Description 📝'),
          content: TextField(
            controller: descriptionController,
            decoration: const InputDecoration(labelText: 'Description'),
            maxLines: 4,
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
                Navigator.of(context).pop(); // Close dialog

                final String newDescription = descriptionController.text;

                if (newDescription == short.description) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Description not changed.')),
                  );
                  return;
                }

                // 1. Call the API
                final bool success = await _videoService.updateShortDescription(
                  videoId: short.id,
                  newDescription: newDescription,
                );

                if (success) {
                  // 2. SUCCESS: Update the single short video in the state
                  setState(() {
                    _short = short.copyWith(description: newDescription);
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Description updated successfully! 👍')),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Failed to update description. Try again.')),
                  );
                }
              },
            ),
          ],
        );
      },
    );
  }

}