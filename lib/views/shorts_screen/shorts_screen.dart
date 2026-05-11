import 'dart:convert';

import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:lottie/lottie.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:video_player/video_player.dart';
import 'package:vindie_stream/views/navigation_screen/navigation_screen.dart';

import '../../widgets/logged_in_widget.dart';


class ShortVideo {
  final String id;
  final String description;
  final String videoUrl;
  final String creatorId; // The ID of the person who created the video.
  final List<dynamic> likes;
  final List<dynamic> dislikes;
  final List<dynamic> shares;

  ShortVideo({
    required this.id,
    required this.description,

    required this.videoUrl,
    required this.creatorId,
    required this.likes,
    required this.dislikes,
    required this.shares,
  });

  factory ShortVideo.fromJson(Map<String, dynamic> json) {
    return ShortVideo(
      id: json['_id'],
      description: json['description'] ?? 'No description available',
      videoUrl: json['videoUrl'],
      creatorId: json['creator'], // This is the ID we need for the subscription.
      likes: json['likes'] ?? [],
      dislikes: json['dislikes'] ?? [],
      shares: json['shares'] ?? [],
    );
  }
  ShortVideo copyWith({
    String? id,
    String? description,
    String? videoUrl,
    String? creatorId,
    List<dynamic>? likes,
    List<dynamic>? dislikes,
    List<dynamic>? shares,
  }) {
    return ShortVideo(
      id: id ?? this.id,
      description: description ?? this.description, // <-- This allows updating the description
      videoUrl: videoUrl ?? this.videoUrl,
      creatorId: creatorId ?? this.creatorId,
      likes: likes ?? this.likes,
      dislikes: dislikes ?? this.dislikes,
      shares: shares ?? this.shares,
    );
  }
}


class VideoUpdateService {
  final String _baseUrl = 'https://backend-vindie-stream.onrender.com/api/v1/users/';
  final String _videoType = 'short';

  Future<String?> _getToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  /// Updates the description of a short video.
  Future<bool> updateShortDescription({
    required String videoId,
    required String newDescription,
  }) async {
    final token = await _getToken();

    if (token == null) {
      print('Error: Auth token not found.');
      return false;
    }

    // The URL pattern remains: /api/v1/users/{videoId}/update
    final String url = '$_baseUrl$videoId/update';

    // Construct the body: only description and required fields
    final Map<String, dynamic> body = {
      'videoId': videoId,
      'videoType': _videoType, // **Set to 'short'**
      'description': newDescription,
    };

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
}


class ShortsScreenBackend extends StatefulWidget {
  const ShortsScreenBackend({Key? key}) : super(key: key);

  @override
  State<ShortsScreenBackend> createState() => _ShortsScreenBackendState();
}

class _ShortsScreenBackendState extends State<ShortsScreenBackend> {

  List<ShortVideo> _shorts = [];
  bool _isLoading = true;
  String _errorMessage = '';
  String? _currentUserId; // To store the current user's ID

  final Map<int, VideoPlayerController> _videoControllers = {};
  int _currentVideoIndex = 0;
  final PageController _pageController = PageController();

  bool _isSubscribed = false;
  String? _message;
  String? _displayedCreatorId;
  bool isPlaying = false;
  int selectedTabIndex = 0;

  // Add a map to store creator profiles
  final Map<String, CreatorProfile> _creatorProfiles = {};

  Future<void> _fetchCreatorProfile(String creatorId) async {
    // If we already have the profile, don't fetch again
    if (_creatorProfiles.containsKey(creatorId)) {
      return;
    }

    final String apiUrl = 'https://backend-vindie-stream.onrender.com/api/v1/users/creator-profile/$creatorId';

    final client = http.Client();
    try {
      final response = await client.get(
        Uri.parse(apiUrl),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);

        setState(() {
          _creatorProfiles[creatorId] = CreatorProfile.fromJson(responseData);
        });
      } else {
        print('Failed to load creator profile for $creatorId. Status: ${response.statusCode}');
      }
    } catch (e) {
      print('An error occurred while fetching creator profile: $e');
    } finally {
      client.close();
    }
  }

  Future<void> _loadSubscriptionStatus(String creatorId) async {
    final prefs = await SharedPreferences.getInstance();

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
        // The UI is already updated, so no setState needed here unless it fails
      } else {
        // Revert the UI change on failure
        final responseBody = jsonDecode(response.body);
        setState(() {
          _isSubscribed = !_isSubscribed; // Revert the change
          _message = 'Failed to toggle subscription: ${responseBody['message']}';
        });
      }
    } catch (e) {
      // Revert the UI change on error
      setState(() {
        _isSubscribed = !_isSubscribed; // Revert the change
        _message = 'An error occurred while toggling subscription: $e';
      });
    }
  }

  Future<void> _likeVideo(String videoId) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');
    final String? userId = prefs.getString('creatorId');
    _currentUserId = userId;

    if (token == null || userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Authentication token or user ID not found. Please log in.')),
      );
      return;
    }

    final String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/videos/$videoId/like";

    // Instant UI update
    setState(() {
      final short = _shorts.firstWhere((s) => s.id == videoId);
      final isLiked = short.likes.any((like) => like['_id'] == userId);
      final isDisliked = short.dislikes.any((dislike) => dislike['_id'] == userId);

      if (isDisliked) {
        short.dislikes.removeWhere((dislike) => dislike['_id'] == userId);
      }

      if (isLiked) {
        short.likes.removeWhere((like) => like['_id'] == userId);
      } else {
        short.likes.add({'_id': userId, 'likedAt': DateTime.now().toIso8601String()});
      }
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
        final short = _shorts.firstWhere((s) => s.id == videoId);
        // Revert the UI change on failure
        setState(() {
          final isLiked = short.likes.any((like) => like['_id'] == userId);
          if (isLiked) {
            short.likes.removeWhere((like) => like['_id'] == userId);
          } else {
            short.likes.add({'_id': userId, 'likedAt': DateTime.now().toIso8601String()});
          }
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to like video. Status: ${response.statusCode}')),
        );
      }
    } catch (e) {
      final short = _shorts.firstWhere((s) => s.id == videoId);
      // Revert the UI change on error
      setState(() {
        final isLiked = short.likes.any((like) => like['_id'] == userId);
        if (isLiked) {
          short.likes.removeWhere((like) => like['_id'] == userId);
        } else {
          short.likes.add({'_id': userId, 'likedAt': DateTime.now().toIso8601String()});
        }
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('An error occurred while liking the video: $e', )),

      );
    }
  }

  Future<void> _dislikeVideo(String videoId) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');
    final String? userId = prefs.getString('creatorId');
    _currentUserId = userId;

    if (token == null || userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Authentication token or user ID not found. Please log in.')),
      );
      return;
    }

    final String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/videos/$videoId/dislike";

    // Instant UI update
    setState(() {
      final short = _shorts.firstWhere((s) => s.id == videoId);
      final isLiked = short.likes.any((like) => like['_id'] == userId);
      final isDisliked = short.dislikes.any((dislike) => dislike['_id'] == userId);

      if (isLiked) {
        short.likes.removeWhere((like) => like['_id'] == userId);
      }

      if (isDisliked) {
        short.dislikes.removeWhere((dislike) => dislike['_id'] == userId);
      } else {
        short.dislikes.add({'_id': userId, 'dislikedAt': DateTime.now().toIso8601String()});
      }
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
        final short = _shorts.firstWhere((s) => s.id == videoId);
        // Revert the UI change on failure
        setState(() {
          final isDisliked = short.dislikes.any((dislike) => dislike['_id'] == userId);
          if (isDisliked) {
            short.dislikes.removeWhere((dislike) => dislike['_id'] == userId);
          } else {
            short.dislikes.add({'_id': userId, 'dislikedAt': DateTime.now().toIso8601String()});
          }
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to dislike video. Status: ${response.statusCode}')),
        );
      }
    } catch (e) {
      final short = _shorts.firstWhere((s) => s.id == videoId);
      // Revert the UI change on error
      setState(() {
        final isDisliked = short.dislikes.any((dislike) => dislike['_id'] == userId);
        if (isDisliked) {
          short.dislikes.removeWhere((dislike) => dislike['_id'] == userId);
        } else {
          short.dislikes.add({'_id': userId, 'dislikedAt': DateTime.now().toIso8601String()});
        }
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
        print('Response body: ${response.body}');
      }
    } catch (e) {
      print('An error occurred while tracking view: $e');
    }
  }

  Future<void> _shareVideo(ShortVideo short) async {
    try {
      final String shareText = 'Check out this short video: ${short.description}\n\n${short.videoUrl}';
      await Share.share(shareText, subject: 'Short Video from Vindie Stream');
    } catch (e) {
      print('Error sharing video: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchShorts();

    _pageController.addListener(() {
      final newIndex = _pageController.page!.round();
      if (newIndex != _currentVideoIndex) {
        _onPageChanged(newIndex);
      }
    });
  }

  void _onPageChanged(int newIndex) async {
    // Pause old video
    if (_videoControllers.containsKey(_currentVideoIndex)) {
      _videoControllers[_currentVideoIndex]?.pause();
    }

    // Play the new video immediately on swipe
    if (_videoControllers.containsKey(newIndex)) {
      await _videoControllers[newIndex]?.play();
      _trackView(_shorts[newIndex].id);
    } else {
      await _initializeAndPlayVideo(newIndex, autoPlay: true);
    }

    _currentVideoIndex = newIndex;
    final short = _shorts[newIndex];
    
    // Fetch creator profile when page changes
    _fetchCreatorProfile(short.creatorId);
    await _loadSubscriptionStatus(short.creatorId);
  }

  Future<void> _initializeAndPlayVideo(int index, {bool autoPlay = true}) async {
    if (_videoControllers.containsKey(index)) {
      if (autoPlay) {
        _videoControllers[index]?.play();
      }
      return;
    }

    final short = _shorts[index];
    final controller = VideoPlayerController.networkUrl(Uri.parse(short.videoUrl));

    _videoControllers[index] = controller;
    await controller.initialize();
    controller.setLooping(false);
    if (autoPlay) {
      await controller.play();
      _trackView(short.id);
    }

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _fetchShorts() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');
    final String? userId = prefs.getString('creatorId');
    _currentUserId = userId;

    if (token == null) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'AUTHENTICATION_REQUIRED';
      });
      return;
    }
    const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/videos/shorts";

    try {
      final http.Response response = await http.get(
        Uri.parse(apiUrl),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> responseBody = jsonDecode(response.body);
        setState(() {
          _shorts = responseBody.map((shortJson) => ShortVideo.fromJson(shortJson)).toList();
          _isLoading = false;
        });
        if (_shorts.isNotEmpty) {
          _initializeAndPlayVideo(0);
          // Fetch creator profile for the first video
          _fetchCreatorProfile(_shorts[0].creatorId);
          await _loadSubscriptionStatus(_shorts[0].creatorId);
        }
      } else {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        setState(() {
          _isLoading = false;
          _errorMessage = 'Failed to load shorts. Status code: ${response.statusCode}. Error: ${responseBody['message']}';
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'An error occurred: $e';
      });
    }
  }

  @override
  void dispose() {
    _videoControllers.forEach((key, controller) => controller.dispose());
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body:
      _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _errorMessage == 'AUTHENTICATION_REQUIRED'
          ? const NotLoggedInWidget()
          : _errorMessage.isNotEmpty
          ? Center(child: Text(_errorMessage, style: const TextStyle(color: Colors.red)))
          :
      PageView.builder(
        scrollDirection: Axis.vertical,
        controller: _pageController,
        itemCount: _shorts.length,
        itemBuilder: (context, index) {
          final short = _shorts[index];
          final controller = _videoControllers[index];

          final isLiked = _currentUserId != null && short.likes.any((like) => like['_id'] == _currentUserId);
          final isDisliked = _currentUserId != null && short.dislikes.any((dislike) => dislike['_id'] == _currentUserId);

          if (controller == null) {
            _initializeAndPlayVideo(index);
            return const Center(child: CircularProgressIndicator());
          }
          
          // Get creator profile for this short
          final creatorProfile = _creatorProfiles[short.creatorId];
          
          return Stack(
            children: [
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
                    if (_currentUserId != null && short.creatorId == _currentUserId)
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
                  ],
                ),
              ),

              Positioned(
                bottom: 81,
                left: 16,
                right: 16,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SpecificChannelPage(
                              creatorId: short.creatorId,
                            ),
                          ),
                        );
                      },
                      child: Row(
  mainAxisAlignment: MainAxisAlignment.start,
  children: [
   
    (creatorProfile?.user?.profileImg != null && creatorProfile!.user!.profileImg!.isNotEmpty)
        ? CircleAvatar(
            radius: 25,
            backgroundImage: NetworkImage(creatorProfile.user!.profileImg!),
          )
        : const Icon(Icons.account_circle, color: Colors.white, size: 50),
    const SizedBox(width: 10),
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       
        Text(
          creatorProfile?.user?.fullName ?? 'Creator',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 3),
    
        Text(
          '${_formatSubscriberCount(creatorProfile?.user?.subscribers ?? 0)} subscribers',
          style: const TextStyle(color: Colors.white),
        ),
      ],
    ),
  ],
),
                  
                    ),
                    CustomActionButton(
                      text: _isSubscribed ? 'Subscribed' : 'Subscribe',
                      onPressed: () => _toggleSubscription(short.creatorId),
                      width: MediaQuery.of(context).size.width * 0.37,
                      backgroundColor: _isSubscribed ? const Color(0xff7379BA) : Colors.red,
                      height: 50,
                    ),
                  ],
                ),
              ),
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
                        Navigator.push(context, MaterialPageRoute(builder: (context) => NavigationScreen()));
                      },
                      child: Center(
                        child: Icon(Icons.arrow_back, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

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

  // Helper method to format subscriber count
  String _formatSubscriberCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    } else {
      return count.toString();
    }
  }

  final VideoUpdateService _videoService = VideoUpdateService();
  void _showEditDescriptionDialog(ShortVideo short) {
    // Controller initialized with the current description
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

                // Only call API if the description has actually changed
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
                  // 2. SUCCESS: Manually update the specific short video in the list immutably
                  setState(() {
                    final index = _shorts.indexWhere((s) => s.id == short.id);

                    if (index != -1) {
                      // **CORRECT WAY:** Create a new ShortVideo object using copyWith
                      final updatedShort = _shorts[index].copyWith(
                        description: newDescription,
                      );

                      // Replace the old object with the new one in the state list
                      _shorts[index] = updatedShort;
                    }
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

class CustomActionButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double width;
  final double height;
  final Color backgroundColor;

  const CustomActionButton({
    Key? key,
    required this.text,
    required this.onPressed,
    required this.width,
    required this.height,
    required this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 10),
        ),
      ),
    );
  }
}






///

// --- Start of Data Models ---
// These models are created based on the JSON response you provided.
// class UserData {
//   final String id;
//   final String fullName;
//   final int subscribers;
//   final String profileImg;
//
//   UserData({
//     required this.id,
//     required this.fullName,
//     required this.subscribers,
//     required this.profileImg,
//   });
//
//   factory UserData.fromJson(Map<String, dynamic> json) {
//     return UserData(
//       id: json['_id'],
//       fullName: json['fullName'] ?? 'N/A',
//       subscribers: json['subscribers'] ?? 0,
//       profileImg: json['profileImg'] ?? 'https://via.placeholder.com/150',
//     );
//   }
// }
// class MovieCreator {
//   final String id;
//   final String title;
//   final String moviePoster;
//   final String videoUrl;
//
//   MovieCreator({
//     required this.id,
//     required this.title,
//     required this.moviePoster,
//     required this.videoUrl,
//   });
//
//   factory MovieCreator.fromJson(Map<String, dynamic> json) {
//     return MovieCreator(
//       id: json['_id'],
//       title: json['title'] ?? 'No Title',
//       moviePoster: json['moviePoster'] ?? 'https://via.placeholder.com/150',
//       videoUrl: json['videoUrl'] ?? '',
//     );
//   }
// }
// class Short {
//   final String id;
//   final String description;
//   final String videoUrl;
//
//   Short({
//     required this.id,
//     required this.description,
//     required this.videoUrl,
//   });
//
//   factory Short.fromJson(Map<String, dynamic> json) {
//     return Short(
//       id: json['_id'],
//       description: json['description'] ?? 'No description available',
//       videoUrl: json['videoUrl'] ?? '',
//     );
//   }
// }
// class Series {
//   final String id;
//   final String title;
//   final String seriesPoster;
//
//   Series({
//     required this.id,
//     required this.title,
//     required this.seriesPoster,
//   });
//
//   factory Series.fromJson(Map<String, dynamic> json) {
//     // The series JSON is complex. We'll just grab the first season's poster for display.
//     String posterUrl = 'https://via.placeholder.com/150';
//     if (json['seasons'] != null && json['seasons'].isNotEmpty) {
//       if (json['seasons'][0]['seasonPoster'] != null) {
//         posterUrl = json['seasons'][0]['seasonPoster'];
//       }
//     }
//
//     return Series(
//       id: json['_id'],
//       title: json['title'] ?? 'No Title',
//       seriesPoster: posterUrl,
//     );
//   }
// }
// class ContentData {
//   final List<MovieCreator> movies;
//   final List<Short> shorts;
//   final List<Series> series;
//
//   ContentData({
//     required this.movies,
//     required this.shorts,
//     required this.series,
//   });
//
//   factory ContentData.fromJson(Map<String, dynamic> json) {
//     return ContentData(
//       movies: (json['movies'] as List<dynamic>).map((e) => MovieCreator.fromJson(e)).toList(),
//       shorts: (json['shorts'] as List<dynamic>).map((e) => Short.fromJson(e)).toList(),
//       series: (json['series'] as List<dynamic>).map((e) => Series.fromJson(e)).toList(),
//     );
//   }
// }
// class CreatorProfile {
//   final UserData user;
//   final ContentData content;
//
//   CreatorProfile({
//     required this.user,
//     required this.content,
//   });
//
//   factory CreatorProfile.fromJson(Map<String, dynamic> json) {
//     return CreatorProfile(
//       user: UserData.fromJson(json['user']),
//       content: ContentData.fromJson(json['content']),
//     );
//   }
// }
// // --- End of Data Models ---
// class SpecificChannelPage extends StatefulWidget {
//   final String creatorId;
//
//   const SpecificChannelPage({Key? key, required this.creatorId}) : super(key: key);
//
//   @override
//   State<SpecificChannelPage> createState() => _SpecificChannelPageState();
// }
// class _SpecificChannelPageState extends State<SpecificChannelPage> {
//   CreatorProfile? _creatorProfile;
//   bool _isLoading = true;
//   String? _errorMessage;
//
//   @override
//   void initState() {
//     super.initState();
//     _fetchCreatorProfile();
//   }
//
//   Future<void> _fetchCreatorProfile() async {
//     setState(() {
//       _isLoading = true;
//       _errorMessage = null;
//     });
//
//     final prefs = await SharedPreferences.getInstance();
//     final token = prefs.getString('token');
//
//     // Added a print statement to help with debugging the creatorId
//     print('Fetching creator profile for ID: ${widget.creatorId}');
//     print('Authentication Token: $token');
//
//     if (token == null) {
//       setState(() {
//         _isLoading = false;
//         _errorMessage = 'Authentication token not found. Please log in.';
//       });
//       return;
//     }
//
//     // Check if the creatorId is valid before making the request
//     if (widget.creatorId.isEmpty) {
//       setState(() {
//         _isLoading = false;
//         _errorMessage = 'Creator ID is missing.';
//       });
//       return;
//     }
//
//     final String apiUrl = 'https://backend-vindie-stream.onrender.com/api/v1/users/creator-profile';
//
//     print('Using API URL: $apiUrl');
//
//     // --- Start of the fix for the non-standard GET request with a body ---
//     final client = http.Client();
//     try {
//       // Manually create an HTTP request object
//       final request = http.Request('GET', Uri.parse(apiUrl));
//
//       // Set headers from the Postman request
//       request.headers['Content-Type'] = 'application/x-www-form-urlencoded';
//       request.headers['Authorization'] = 'Bearer $token';
//
//       // Manually encode and add the body
//       // This is the crucial part that allows us to send a body with a GET request
//       request.bodyFields = {'creatorId': widget.creatorId};
//
//       // Send the request and get the response stream
//       final streamedResponse = await client.send(request);
//
//       // Read the response from the stream
//       final responseBody = await streamedResponse.stream.bytesToString();
//
//       print('Response Status Code: ${streamedResponse.statusCode}');
//       print('Response Body: $responseBody');
//
//       if (streamedResponse.statusCode == 200) {
//         final Map<String, dynamic> responseData = jsonDecode(responseBody);
//         setState(() {
//           _creatorProfile = CreatorProfile.fromJson(responseData);
//           _isLoading = false;
//         });
//       } else {
//         String errorMsg = 'Failed to load profile. Status: ${streamedResponse.statusCode}';
//         try {
//           final Map<String, dynamic> errorBody = jsonDecode(responseBody);
//           errorMsg = errorBody['message'] ?? errorMsg;
//         } catch (e) {
//           // The response body was not valid JSON (likely HTML), so we use the default message.
//         }
//
//         setState(() {
//           _isLoading = false;
//           _errorMessage = errorMsg;
//         });
//       }
//     } catch (e) {
//       setState(() {
//         _isLoading = false;
//         _errorMessage = 'An error occurred: $e';
//       });
//     } finally {
//       client.close(); // Important to close the client to release resources
//     }
//     // --- End of the fix ---
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Creator Profile'),
//         backgroundColor: Colors.black,
//       ),
//       body: _isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : _errorMessage != null
//           ? Center(child: Text(_errorMessage!, style: const TextStyle(color: Colors.red)))
//           : SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             // Profile Header
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 children: [
//                   CircleAvatar(
//                     radius: 50,
//                     backgroundImage: NetworkImage(_creatorProfile!.user.profileImg),
//                     backgroundColor: Colors.grey,
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     _creatorProfile!.user.fullName,
//                     style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 5),
//                   Text(
//                     '${_creatorProfile!.user.subscribers} Subscribers',
//                     style: TextStyle(fontSize: 16, color: Colors.grey[600]),
//                   ),
//                 ],
//               ),
//             ),
//             const Divider(),
//
//             // Shorts Section
//             _buildContentSection(
//               title: 'Shorts',
//               items: _creatorProfile!.content.shorts,
//               itemBuilder: (context, short) {
//                 return Container(
//                   width: 150,
//                   margin: const EdgeInsets.symmetric(horizontal: 8),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Placeholder for video thumbnail
//                       Container(
//                         height: 200,
//                         width: 150,
//                         color: Colors.grey[800],
//                         child: const Icon(Icons.play_circle_fill, color: Colors.white, size: 50),
//                       ),
//                       const SizedBox(height: 5),
//                       Text(
//                         short.description,
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                         style: const TextStyle(fontSize: 14),
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//
//             const Divider(),
//
//             // Movies Section
//             _buildContentSection(
//               title: 'Movies',
//               items: _creatorProfile!.content.movies,
//               itemBuilder: (context, movie) {
//                 return Container(
//                   width: 150,
//                   margin: const EdgeInsets.symmetric(horizontal: 8),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Image.network(
//                         movie.moviePoster,
//                         height: 200,
//                         width: 150,
//                         fit: BoxFit.cover,
//                         errorBuilder: (context, error, stackTrace) =>
//                             Container(
//                               height: 200,
//                               width: 150,
//                               color: Colors.grey,
//                               child: const Icon(Icons.movie, size: 50),
//                             ),
//                       ),
//                       const SizedBox(height: 5),
//                       Text(
//                         movie.title,
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//
//             const Divider(),
//
//             // Series Section
//             _buildContentSection(
//               title: 'Series',
//               items: _creatorProfile!.content.series,
//               itemBuilder: (context, series) {
//                 return Container(
//                   width: 150,
//                   margin: const EdgeInsets.symmetric(horizontal: 8),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Image.network(
//                         series.seriesPoster,
//                         height: 200,
//                         width: 150,
//                         fit: BoxFit.cover,
//                         errorBuilder: (context, error, stackTrace) =>
//                             Container(
//                               height: 200,
//                               width: 150,
//                               color: Colors.grey,
//                               child: const Icon(Icons.tv, size: 50),
//                             ),
//                       ),
//                       const SizedBox(height: 5),
//                       Text(
//                         series.title,
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Helper method to build a horizontal content section
//   Widget _buildContentSection<T>({
//     required String title,
//     required List<T> items,
//     required Widget Function(BuildContext, T) itemBuilder,
//   }) {
//     if (items.isEmpty) {
//       return Container();
//     }
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//           child: Text(
//             title,
//             style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//           ),
//         ),
//         SizedBox(
//           height: 250, // Fixed height for the horizontal list
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: items.length,
//             itemBuilder: (context, index) => itemBuilder(context, items[index]),
//           ),
//         ),
//       ],
//     );
//   }
// }

///

class UserData {
  final String id;
  final String fullName;
  final int subscribers;
  final String profileImg;

  UserData({
    required this.id,
    required this.fullName,
    required this.subscribers,
    required this.profileImg,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['_id'],
      fullName: json['fullName'] ?? 'N/A',
      subscribers: json['subscribers'] ?? 0,
      profileImg: json['profileImg'] ?? 'https://via.placeholder.com/150',
    );
  }
}
// Nested Models for Movies
class MovieDetails {
  final String cast;
  final String directorName;
  final String writerName;
  final String contentAdvisory;
  final List<String> tags;
  final List<String> genre;
  final List<String> languages;
  final String contentRating;

  MovieDetails({
    required this.cast,
    required this.directorName,
    required this.writerName,
    required this.contentAdvisory,
    required this.tags,
    required this.genre,
    required this.languages,
    required this.contentRating,
  });

  factory MovieDetails.fromJson(Map<String, dynamic> json) {
    return MovieDetails(
      cast: json['cast'] ?? 'N/A',
      directorName: json['directorName'] ?? 'N/A',
      writerName: json['writerName'] ?? 'N/A',
      contentAdvisory: json['contentAdvisory'] ?? 'N/A',
      tags: List<String>.from(json['tags'] ?? []),
      genre: List<String>.from(json['genre'] ?? []),
      languages: List<String>.from(json['languages'] ?? []),
      contentRating: json['contentRating'] ?? 'N/A',
    );
  }
}

class Like {
  final String id;
  final String likedAt;

  Like({
    required this.id,
    required this.likedAt,
  });

  factory Like.fromJson(Map<String, dynamic> json) {
    return Like(
      id: json['_id'],
      likedAt: json['likedAt'],
    );
  }
}

// class MovieCreator {
//   final String id;
//   final String title;
//   final String description;
//   final String videoType;
//   final String moviePoster;
//   final List<MovieDetails> movieDetails;
//   final String creator;
//   final String videoUrl;
//   final String trailerUrl;
//   final List<String> views;
//   final List<Like> likes;
//   final List<Like> dislikes;
//   final List<String> shares;
//   final String createdAt;
//   final String updatedAt;
//
//   MovieCreator({
//     required this.id,
//     required this.title,
//     required this.description,
//     required this.videoType,
//     required this.moviePoster,
//     required this.movieDetails,
//     required this.creator,
//     required this.videoUrl,
//     required this.trailerUrl,
//     required this.views,
//     required this.likes,
//     required this.dislikes,
//     required this.shares,
//     required this.createdAt,
//     required this.updatedAt,
//   });
//
//   factory MovieCreator.fromJson(Map<String, dynamic> json) {
//     return MovieCreator(
//       id: json['_id'],
//       title: json['title'] ?? 'No Title',
//       description: json['description'] ?? 'No Description',
//       videoType: json['videoType'] ?? 'movie',
//       moviePoster: json['moviePoster'] ?? 'https://via.placeholder.com/150',
//       movieDetails: (json['movieDetails'] as List<dynamic>).map((e) => MovieDetails.fromJson(e)).toList(),
//       creator: json['creator'] ?? 'N/A',
//       videoUrl: json['videoUrl'] ?? '',
//       trailerUrl: json['trailerUrl'] ?? '',
//       views: List<String>.from(json['views'] ?? []),
//       likes: (json['likes'] as List<dynamic>).map((e) => Like.fromJson(e)).toList(),
//       dislikes: (json['dislikes'] as List<dynamic>).map((e) => Like.fromJson(e)).toList(),
//       shares: List<String>.from(json['shares'] ?? []),
//       createdAt: json['createdAt'] ?? '',
//       updatedAt: json['updatedAt'] ?? '',
//     );
//   }
// }
//
// class Short {
//   final String id;
//   final String description;
//   final String videoType;
//   final String videoUrl;
//   final String creator;
//   final List<String> views;
//   final List<Like> likes;
//   final List<Like> dislikes;
//   final List<String> shares;
//   final String createdAt;
//   final String updatedAt;
//
//   Short({
//     required this.id,
//     required this.description,
//     required this.videoType,
//     required this.videoUrl,
//     required this.creator,
//     required this.views,
//     required this.likes,
//     required this.dislikes,
//     required this.shares,
//     required this.createdAt,
//     required this.updatedAt,
//   });
//
//   factory Short.fromJson(Map<String, dynamic> json) {
//     return Short(
//       id: json['_id'],
//       description: json['description'] ?? 'No description available',
//       videoType: json['videoType'] ?? 'short',
//       videoUrl: json['videoUrl'] ?? '',
//       creator: json['creator'] ?? 'N/A',
//       views: List<String>.from(json['views'] ?? []),
//       likes: (json['likes'] as List<dynamic>).map((e) => Like.fromJson(e)).toList(),
//       dislikes: (json['dislikes'] as List<dynamic>).map((e) => Like.fromJson(e)).toList(),
//       shares: List<String>.from(json['shares'] ?? []),
//       createdAt: json['createdAt'] ?? '',
//       updatedAt: json['updatedAt'] ?? '',
//     );
//   }
// }
//
// class Episode {
//   final int episodeNumber;
//   final String episodePoster;
//   final String videoUrl;
//   final String? trailerUrl;
//   final List<dynamic> episodeDetails; // Assuming this is an empty array or complex object
//   final List<String> views;
//   final List<Like> likes;
//   final List<Like> dislikes;
//   final List<String> shares;
//
//   Episode({
//     required this.episodeNumber,
//     required this.episodePoster,
//     required this.videoUrl,
//     this.trailerUrl,
//     required this.episodeDetails,
//     required this.views,
//     required this.likes,
//     required this.dislikes,
//     required this.shares,
//   });
//
//   factory Episode.fromJson(Map<String, dynamic> json) {
//     return Episode(
//       episodeNumber: json['episodeNumber'] ?? 0,
//       episodePoster: json['episodePoster'] ?? 'https://via.placeholder.com/150',
//       videoUrl: json['videoUrl'] ?? '',
//       trailerUrl: json['trailerUrl'],
//       episodeDetails: List<dynamic>.from(json['episodeDetails'] ?? []),
//       views: List<String>.from(json['views'] ?? []),
//       likes: (json['likes'] as List<dynamic>).map((e) => Like.fromJson(e)).toList(),
//       dislikes: (json['dislikes'] as List<dynamic>).map((e) => Like.fromJson(e)).toList(),
//       shares: List<String>.from(json['shares'] ?? []),
//     );
//   }
// }
class MovieCreator {
  final String id;
  final String title;
  final String description;
  final String videoType;
  final String moviePoster;
  final List<MovieDetails> movieDetails;
  final String creator;
  final String videoUrl;
  final String trailerUrl;
  final List<dynamic> views; // Changed to dynamic to handle both empty and object lists
  final List<Like> likes;
  final List<Like> dislikes;
  final List<String> shares; // Assuming this is always a list of strings
  final String createdAt;
  final String updatedAt;

  MovieCreator({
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
  });

  factory MovieCreator.fromJson(Map<String, dynamic> json) {
    return MovieCreator(
      id: json['_id'],
      title: json['title'] ?? 'No Title',
      description: json['description'] ?? 'No Description',
      videoType: json['videoType'] ?? 'movie',
      moviePoster: json['moviePoster'] ?? 'https://via.placeholder.com/150',
      movieDetails: (json['movieDetails'] as List<dynamic>).map((e) => MovieDetails.fromJson(e as Map<String, dynamic>)).toList(),
      creator: json['creator'] ?? 'N/A',
      videoUrl: json['videoUrl'] ?? '',
      trailerUrl: json['trailerUrl'] ?? '',
      views: json['views'] as List<dynamic>,
      likes: (json['likes'] as List<dynamic>).map((e) => Like.fromJson(e as Map<String, dynamic>)).toList(),
      dislikes: (json['dislikes'] as List<dynamic>).map((e) => Like.fromJson(e as Map<String, dynamic>)).toList(),
      shares: List<String>.from(json['shares'] ?? []),
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
    );
  }
}

class Short {
  final String id;
  final String description;
  final String videoType;
  final String videoUrl;
  final String creator;
  final List<dynamic> views; // Changed to dynamic
  final List<Like> likes;
  final List<Like> dislikes;
  final List<String> shares;
  final String createdAt;
  final String updatedAt;

  Short({
    required this.id,
    required this.description,
    required this.videoType,
    required this.videoUrl,
    required this.creator,
    required this.views,
    required this.likes,
    required this.dislikes,
    required this.shares,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Short.fromJson(Map<String, dynamic> json) {
    return Short(
      id: json['_id'],
      description: json['description'] ?? 'No description available',
      videoType: json['videoType'] ?? 'short',
      videoUrl: json['videoUrl'] ?? '',
      creator: json['creator'] ?? 'N/A',
      views: json['views'] as List<dynamic>,
      likes: (json['likes'] as List<dynamic>).map((e) => Like.fromJson(e as Map<String, dynamic>)).toList(),
      dislikes: (json['dislikes'] as List<dynamic>).map((e) => Like.fromJson(e as Map<String, dynamic>)).toList(),
      shares: List<String>.from(json['shares'] ?? []),
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
    );
  }
}

class Episode {
  final int episodeNumber;
  final String episodePoster;
  final String videoUrl;
  final String? trailerUrl;
  final List<dynamic> episodeDetails;
  final List<dynamic> views; // Changed to dynamic
  final List<Like> likes;
  final List<Like> dislikes;
  final List<String> shares;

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

  factory Episode.fromJson(Map<String, dynamic> json) {
    return Episode(
      episodeNumber: json['episodeNumber'] ?? 0,
      episodePoster: json['episodePoster'] ?? 'https://via.placeholder.com/150',
      videoUrl: json['videoUrl'] ?? '',
      trailerUrl: json['trailerUrl'],
      episodeDetails: List<dynamic>.from(json['episodeDetails'] ?? []),
      views: json['views'] as List<dynamic>,
      likes: (json['likes'] as List<dynamic>).map((e) => Like.fromJson(e as Map<String, dynamic>)).toList(),
      dislikes: (json['dislikes'] as List<dynamic>).map((e) => Like.fromJson(e as Map<String, dynamic>)).toList(),
      shares: List<String>.from(json['shares'] ?? []),
    );
  }
}

class Season {
  final int seasonNumber;
  final String seasonPoster;
  final List<Episode> episodes;

  Season({
    required this.seasonNumber,
    required this.seasonPoster,
    required this.episodes,
  });

  factory Season.fromJson(Map<String, dynamic> json) {
    return Season(
      seasonNumber: json['seasonNumber'] ?? 0,
      seasonPoster: json['seasonPoster'] ?? 'https://via.placeholder.com/150',
      episodes: (json['episodes'] as List<dynamic>).map((e) => Episode.fromJson(e)).toList(),
    );
  }
}

class Series {
  final String id;
  final String title;
  final String description;
  final String videoType;
  final String creator;
  final List<Season> seasons;
  final String createdAt;
  final String updatedAt;

  Series({
    required this.id,
    required this.title,
    required this.description,
    required this.videoType,
    required this.creator,
    required this.seasons,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Series.fromJson(Map<String, dynamic> json) {
    return Series(
      id: json['_id'],
      title: json['title'] ?? 'No Title',
      description: json['description'] ?? 'No Description',
      videoType: json['videoType'] ?? 'series',
      creator: json['creator'] ?? 'N/A',
      seasons: (json['seasons'] as List<dynamic>).map((e) => Season.fromJson(e)).toList(),
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
    );
  }
}

class ContentData {
  final List<MovieCreator> movies;
  final List<Short> shorts;
  final List<Series> series;

  ContentData({
    required this.movies,
    required this.shorts,
    required this.series,
  });

  factory ContentData.fromJson(Map<String, dynamic> json) {
    return ContentData(
      movies: (json['movies'] as List<dynamic>).map((e) => MovieCreator.fromJson(e)).toList(),
      shorts: (json['shorts'] as List<dynamic>).map((e) => Short.fromJson(e)).toList(),
      series: (json['series'] as List<dynamic>).map((e) => Series.fromJson(e)).toList(),
    );
  }
}

class CreatorProfile {
  final UserData user;
  final ContentData content;

  CreatorProfile({
    required this.user,
    required this.content,
  });

  factory CreatorProfile.fromJson(Map<String, dynamic> json) {
    return CreatorProfile(
      user: UserData.fromJson(json['user']),
      content: ContentData.fromJson(json['content']),
    );
  }
}


class VideoPlayerPage extends StatefulWidget {
  final String videoUrl;
  final String title;

  const VideoPlayerPage({
    Key? key,
    required this.videoUrl,
    required this.title,
  }) : super(key: key);

  @override
  State<VideoPlayerPage> createState() => _VideoPlayerPageState();
}

class _VideoPlayerPageState extends State<VideoPlayerPage> {
  late VideoPlayerController _videoPlayerController;
  ChewieController? _chewieController;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  Future<void> _initializePlayer() async {
    try {
      _videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl));
      await _videoPlayerController.initialize();
      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController,
        autoPlay: true,
        looping: true,
        allowFullScreen: true,
        showControlsOnInitialize: false,
        fullScreenByDefault: false,
        errorBuilder: (context, errorMessage) {
          return Center(
            child: Text(
              'Error playing video: $errorMessage',
              style: const TextStyle(color: Colors.white),
            ),
          );
        },
      );
    } catch (e) {
      print('Error initializing video player: $e');
      _chewieController = null;
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(
          widget.title,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.red))
          : _chewieController != null && _chewieController!.videoPlayerController.value.isInitialized
          ? Center(
        child: AspectRatio(
          aspectRatio: _chewieController!.videoPlayerController.value.aspectRatio,
          child: Chewie(
            controller: _chewieController!,
          ),
        ),
      )
          : const Center(
        child: Text(
          'Could not load video. Please check the URL.',
          style: TextStyle(color: Colors.white),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }


}

// class SpecificChannelPage extends StatefulWidget {
//   final String creatorId;
//
//   const SpecificChannelPage({Key? key, required this.creatorId}) : super(key: key);
//
//   @override
//   State<SpecificChannelPage> createState() => _SpecificChannelPageState();
// }
//
// class _SpecificChannelPageState extends State<SpecificChannelPage> {
//   CreatorProfile? _creatorProfile;
//   bool _isLoading = true;
//   String? _errorMessage;
//
//   @override
//   void initState() {
//     super.initState();
//     _fetchCreatorProfile();
//   }
//
//   Future<void> _fetchCreatorProfile() async {
//     setState(() {
//       _isLoading = true;
//       _errorMessage = null;
//     });
//
//     final prefs = await SharedPreferences.getInstance();
//     final token = prefs.getString('token');
//
//     if (token == null) {
//       setState(() {
//         _isLoading = false;
//         _errorMessage = 'Authentication token not found. Please log in.';
//       });
//       return;
//     }
//
//     if (widget.creatorId.isEmpty) {
//       setState(() {
//         _isLoading = false;
//         _errorMessage = 'Creator ID is missing.';
//       });
//       return;
//     }
//
//     final String apiUrl = 'https://backend-vindie-stream.onrender.com/api/v1/users/creator-profile';
//
//     final client = http.Client();
//     try {
//       final request = http.Request('GET', Uri.parse(apiUrl));
//       request.headers['Content-Type'] = 'application/x-www-form-urlencoded';
//       request.headers['Authorization'] = 'Bearer $token';
//       request.bodyFields = {'creatorId': widget.creatorId};
//
//       final streamedResponse = await client.send(request);
//       final responseBody = await streamedResponse.stream.bytesToString();
//
//       if (streamedResponse.statusCode == 200) {
//         final Map<String, dynamic> responseData = jsonDecode(responseBody);
//         setState(() {
//           _creatorProfile = CreatorProfile.fromJson(responseData);
//           _isLoading = false;
//         });
//       } else {
//         String errorMsg = 'Failed to load profile. Status: ${streamedResponse.statusCode}';
//         try {
//           final Map<String, dynamic> errorBody = jsonDecode(responseBody);
//           errorMsg = errorBody['message'] ?? errorMsg;
//         } catch (e) {
//           // The response body was not valid JSON, so we use the default message.
//         }
//         setState(() {
//           _isLoading = false;
//           _errorMessage = errorMsg;
//         });
//       }
//     } catch (e) {
//       setState(() {
//         _isLoading = false;
//         _errorMessage = 'An error occurred: $e';
//       });
//     } finally {
//       client.close();
//     }
//   }
//
//   // Helper method to navigate to the video player page
//   void _playVideo(BuildContext context, String videoUrl, String title) {
//     if (videoUrl.isNotEmpty) {
//       // Print the video URL to the console for debugging
//       print('Attempting to play video from URL: $videoUrl');
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => VideoPlayerPage(videoUrl: videoUrl, title: title),
//         ),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Video URL not available.')),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       appBar: AppBar(
//         title: const Text(
//           'Creator Profile',
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         centerTitle: true,
//         iconTheme: const IconThemeData(color: Colors.white),
//       ),
//       body: _isLoading
//           ? const Center(child: CircularProgressIndicator(color: Colors.red))
//           : _errorMessage != null
//           ? Center(child: Text(_errorMessage!, style: const TextStyle(color: Colors.red)))
//           : SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             // --- Banner and Profile Header using a Stack for layering ---
//             Stack(
//               clipBehavior: Clip.none,
//               alignment: Alignment.center,
//               children: [
//                 // Container(
//                 //   height: 200,
//                 //   decoration: const BoxDecoration(
//                 //     image: DecorationImage(
//                 //       image: NetworkImage(
//                 //           'https://via.placeholder.com/1200x400/1e1e1e/808080?text=Channel+Banner'
//                 //       ),
//                 //       fit: BoxFit.fill,
//                 //     ),
//                 //   ),
//                 // ),
//                                   Image.asset(
//                     "assets/images/ban.jpg",
//                     fit: BoxFit.fill,
//                     width: double.infinity,
//                     height: 200,
//                   ),
//
//                 Positioned(
//                   bottom: -60,
//                   child: Container(
//                     padding: const EdgeInsets.all(5),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF121212),
//                       shape: BoxShape.circle,
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.5),
//                           spreadRadius: 8,
//                           blurRadius: 15,
//                         ),
//                       ],
//                     ),
//                     child: CircleAvatar(
//                       radius: 50,
//                       backgroundImage: NetworkImage(_creatorProfile!.user.profileImg),
//                       backgroundColor: Colors.grey,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 70),
//
//             // Redesigned Name and Subscriber Container
//             Center(
//               child: Container(
//                 margin: const EdgeInsets.symmetric(horizontal: 20),
//                 padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(15),
//                   color: const Color(0xFF212121),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.3),
//                       spreadRadius: 2,
//                       blurRadius: 10,
//                       offset: const Offset(0, 5),
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   children: [
//                     Text(
//                       _creatorProfile!.user.fullName,
//                       style: const TextStyle(
//                         fontSize: 28,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                         letterSpacing: 1.2,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       '${_creatorProfile!.user.subscribers} Subscribers',
//                       style: const TextStyle(
//                         fontSize: 18,
//                         color: Colors.grey,
//                         fontStyle: FontStyle.italic,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 30),
//
//             // Shorts Section with professional design
//             _buildContentSection(
//               title: 'Shorts',
//               items: _creatorProfile!.content.shorts,
//               itemBuilder: (context, short) {
//                 return GestureDetector(
//                   onTap: () => _playVideo(context, short.videoUrl, 'Short'),
//                   child: Container(
//                     width: 150, // Fixed width for consistent design
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF1e1e1e),
//                       borderRadius: BorderRadius.circular(15),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.2),
//                           blurRadius: 8,
//                           offset: const Offset(0, 4),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.stretch,
//                       children: [
//                         // Professional-looking placeholder for short video preview
//                         Expanded(
//                           child: Stack(
//                             alignment: Alignment.center,
//                             children: [
//                               ClipRRect(
//                                 borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
//                                 child: Image.network(
//                                   'https://via.placeholder.com/150x200/333333/ffffff?text=Short+Preview',
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                               Container(
//                                 decoration: BoxDecoration(
//                                   shape: BoxShape.circle,
//                                   color: Colors.black.withOpacity(0.6),
//                                 ),
//                                 padding: const EdgeInsets.all(8),
//                                 child: const Icon(
//                                   Icons.play_arrow,
//                                   color: Colors.white,
//                                   size: 40,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.all(12.0),
//                           child: Text(
//                             short.description,
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis,
//                             style: const TextStyle(
//                               fontSize: 14,
//                               color: Colors.white,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//
//             // Movies Section with professional design
//             _buildContentSection(
//               title: 'Movies',
//               items: _creatorProfile!.content.movies,
//               itemBuilder: (context, movie) {
//                 return GestureDetector(
//                   onTap: () => _playVideo(context, movie.videoUrl, movie.title),
//                   child: Container(
//                     width: 150,
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF1e1e1e),
//                       borderRadius: BorderRadius.circular(15),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.2),
//                           blurRadius: 8,
//                           offset: const Offset(0, 4),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         ClipRRect(
//                           borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
//                           child: Image.network(
//                             movie.moviePoster,
//                             height: 200,
//                             width: 150,
//                             fit: BoxFit.cover,
//                             errorBuilder: (context, error, stackTrace) =>
//                                 Container(
//                                   height: 200,
//                                   width: 150,
//                                   color: Colors.grey.withOpacity(0.2),
//                                   child: const Icon(Icons.movie, size: 50, color: Colors.white),
//                                 ),
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.all(12.0),
//                           child: Text(
//                             movie.title,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             style: const TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//
//             // Series Section with professional design
//             _buildContentSection(
//               title: 'Series',
//               items: _creatorProfile!.content.series,
//               itemBuilder: (context, series) {
//                 return GestureDetector(
//                   onTap: () => _playVideo(
//                     context,
//                     series.seasons.isNotEmpty && series.seasons[0].episodes.isNotEmpty
//                         ? series.seasons[0].episodes[0].videoUrl
//                         : '',
//                     series.title,
//                   ),
//                   child: Container(
//                     width: 150,
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF1e1e1e),
//                       borderRadius: BorderRadius.circular(15),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.2),
//                           blurRadius: 8,
//                           offset: const Offset(0, 4),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         ClipRRect(
//                           borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
//                           child: Image.network(
//                             series.seasons.isNotEmpty && series.seasons[0].seasonPoster.isNotEmpty
//                                 ? series.seasons[0].seasonPoster
//                                 : 'https://via.placeholder.com/150',
//                             height: 200,
//                             width: 150,
//                             fit: BoxFit.cover,
//                             errorBuilder: (context, error, stackTrace) =>
//                                 Container(
//                                   height: 200,
//                                   width: 150,
//                                   color: Colors.grey.withOpacity(0.2),
//                                   child: const Icon(Icons.tv, size: 50, color: Colors.white),
//                                 ),
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.all(12.0),
//                           child: Text(
//                             series.title,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             style: const TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Helper method to build a horizontal content section
//   Widget _buildContentSection<T>({
//     required String title,
//     required List<T> items,
//     required Widget Function(BuildContext, T) itemBuilder,
//   }) {
//     if (items.isEmpty) {
//       return Container();
//     }
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//           child: Text(
//             title,
//             style: const TextStyle(
//               fontSize: 22,
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//             ),
//           ),
//         ),
//         SizedBox(
//           height: 280, // Increased height for better visual separation and design
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: items.length,
//             itemBuilder: (context, index) => Padding(
//               padding: const EdgeInsets.only(left: 16.0),
//               child: itemBuilder(context, items[index]),
//             ),
//           ),
//         ),
//         const SizedBox(height: 20),
//       ],
//     );
//   }
// }

class ShortsPreviewPlayer extends StatefulWidget {
  final String videoUrl;

  const ShortsPreviewPlayer({
    Key? key,
    required this.videoUrl,
  }) : super(key: key);

  @override
  _ShortsPreviewPlayerState createState() => _ShortsPreviewPlayerState();
}

class _ShortsPreviewPlayerState extends State<ShortsPreviewPlayer> {
  late VideoPlayerController _videoPlayerController;
  ChewieController? _chewieController;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  Future<void> _initializePlayer() async {
    try {
      _videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl));
      await _videoPlayerController.initialize();
      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController,
        autoPlay: true,
        looping: true,
        showControls: false, // Don't show controls on the preview
        errorBuilder: (context, errorMessage) {
          return Center(
            child: Text(
              'Error loading preview: $errorMessage',
              style: const TextStyle(color: Colors.white, fontSize: 12),
              textAlign: TextAlign.center,
            ),
          );
        },
      );
      // Mute the video for the preview
      _videoPlayerController.setVolume(0.0);
    } catch (e) {
      print('Error initializing preview player: $e');
      _chewieController = null;
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _isLoading
        ? const Center(child: CircularProgressIndicator(color: Colors.red))
        : _chewieController != null && _chewieController!.videoPlayerController.value.isInitialized
        ? ClipRRect(
      borderRadius: BorderRadius.circular(8.0),
      child: Chewie(controller: _chewieController!),
    )
        : Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: const Center(
        child: Icon(Icons.play_circle_fill, color: Colors.white, size: 50),
      ),
    );
  }
}





class SpecificChannelPage extends StatefulWidget {
  final String creatorId;

  const SpecificChannelPage({Key? key, required this.creatorId}) : super(key: key);

  @override
  State<SpecificChannelPage> createState() => _SpecificChannelPageState();
}

class _SpecificChannelPageState extends State<SpecificChannelPage> {
  CreatorProfile? _creatorProfile;
  bool _isLoading = true;
  String? _errorMessage;
  bool isSubscribed = false;
  @override
  void initState() {
    super.initState();
    _fetchCreatorProfile();
  }
  Future<void> _fetchCreatorProfile() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    if (widget.creatorId == null || widget.creatorId.isEmpty) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Creator ID is missing.';
      });
      return;
    }

    final String apiUrl = 'https://backend-vindie-stream.onrender.com/api/v1/users/creator-profile/${widget.creatorId}';

    final client = http.Client();
    try {
      final response = await client.get(
        Uri.parse(apiUrl),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);

        // This is the corrected line.
        // Pass the entire responseData map directly to the fromJson constructor.
        setState(() {
          _creatorProfile = CreatorProfile.fromJson(responseData);
          _isLoading = false;
        });
      } else {
        String errorMsg = 'Failed to load profile. Status: ${response.statusCode}';
        try {
          final Map<String, dynamic> errorBody = jsonDecode(response.body);
          errorMsg = errorBody['message'] ?? errorMsg;
        } catch (e) {
          // The response body was not valid JSON, so we use the default message.
        }
        setState(() {
          _isLoading = false;
          _errorMessage = errorMsg;
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'An error occurred: $e';
      });
    } finally {
      client.close();
    }
  }
 
 
 
 
 
 
  void _playVideo(BuildContext context, String videoUrl, String title) {
    if (videoUrl.isNotEmpty) {
      // Print the video URL to the console for debugging
      print('Attempting to play video from URL: $videoUrl');
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => VideoPlayerPage(videoUrl: videoUrl, title: title),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Video URL not available.')),

      );
    }
  }

  // Helper method to build a grid of movies
  Widget _buildMoviesGrid(List<MovieCreator> movies) {
    if (movies.isEmpty) {
      return const Center(child: Text('No movies available.', style: TextStyle(color: Colors.grey)));
    }
    return GridView.builder(
      padding: const EdgeInsets.all(8.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8.0,
        mainAxisSpacing: 8.0,
        childAspectRatio: 0.7, // Adjust to fit your content's aspect ratio
      ),
      itemCount: movies.length,
      itemBuilder: (context, index) {
        final movie = movies[index];
        return GestureDetector(
          onTap: () => _playVideo(context, movie.videoUrl, movie.title),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 5,
                  offset: const Offset(0, 5),
                ),
              ],
              color: Color(0xff7379BA),
              borderRadius: BorderRadius.circular(7),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Image.network(
                      movie.moviePoster,
                      fit: BoxFit.fill,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.black,
                          child: const Icon(Icons.movie, color: Colors.white, size: 50),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  movie.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Helper method to build a grid of shorts
  // Widget _buildShortsGrid(List<Short> shorts) {
  //   if (shorts.isEmpty) {
  //     return const Center(child: Text('No shorts available.', style: TextStyle(color: Colors.grey)));
  //   }
  //   return Card(
  //     color: Colors.black.withOpacity(0.1),
  //     child: GridView.builder(
  //       padding: const EdgeInsets.all(8.0),
  //       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  //         crossAxisCount: 2,
  //         crossAxisSpacing: 8.0,
  //         mainAxisSpacing: 8.0,
  //         childAspectRatio: 0.7, // Adjust to fit your content's aspect ratio
  //       ),
  //       itemCount: shorts.length,
  //       itemBuilder: (context, index) {
  //         final short = shorts[index];
  //         return GestureDetector(
  //           onTap: () => _playVideo(context, short.videoUrl, 'Short'),
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.stretch,
  //             children: [
  //               Expanded(
  //                 child: Container(
  //                   decoration: BoxDecoration(
  //                     color: Colors.black,
  //                     borderRadius: BorderRadius.circular(8.0),
  //                   ),
  //                   child: const Center(
  //                     child: Icon(Icons.play_circle_fill, color: Colors.white, size: 50),
  //                   ),
  //                 ),
  //               ),
  //               const SizedBox(height: 8),
  //               Text(
  //                 short.description,
  //                 maxLines: 1,
  //                 overflow: TextOverflow.ellipsis,
  //                 style: const TextStyle(
  //                   color: Colors.white,
  //                   fontWeight: FontWeight.bold,
  //                 ),
  //               ),
  //             ],
  //           ),
  //         );
  //       },
  //     ),
  //   );
  // }

  // Helper method to build a grid of series
  Widget _buildShortsGrid(List<Short> shorts) {
    if (shorts.isEmpty) {
      return const Center(child: Text('No shorts available.', style: TextStyle(color: Colors.grey)));
    }
    return GridView.builder(
      padding: const EdgeInsets.all(8.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8.0,
        mainAxisSpacing: 8.0,
        childAspectRatio: 0.7, // Adjust to fit your content's aspect ratio
      ),
      itemCount: shorts.length,
      itemBuilder: (context, index) {
        final short = shorts[index];
        return GestureDetector(
          onTap: () => _playVideo(context, short.videoUrl, 'Short'),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 5,
                  offset: const Offset(0, 5),
                ),
              ],
              color: Color(0xff7379BA),
              borderRadius: BorderRadius.circular(7),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  // Now displays a video preview instead of a static icon
                  child: ShortsPreviewPlayer(videoUrl: short.videoUrl),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    short.description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  Widget _buildSeriesGrid(List<Series> series) {
    if (series.isEmpty) {
      return const Center(child: Text('No series available.', style: TextStyle(color: Colors.grey)));
    }
    return GridView.builder(
      padding: const EdgeInsets.all(8.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8.0,
        mainAxisSpacing: 8.0,
        childAspectRatio: 0.7, // Adjust to fit your content's aspect ratio
      ),
      itemCount: series.length,
      itemBuilder: (context, index) {
        final currentSeries = series[index];
        // Display the poster of the first season
        final posterUrl = currentSeries.seasons.isNotEmpty ? currentSeries.seasons.first.seasonPoster : 'https://via.placeholder.com/150';
        return GestureDetector(
          onTap: () {
            // For now, tapping a series will show a message.
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Tapped on Series: ${currentSeries.title}')),
            );
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 5,
                  offset: const Offset(0, 5),
                ),
              ],
              color: Color(0xff7379BA),
              borderRadius: BorderRadius.circular(7),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Image.network(
                      posterUrl,
                      fit: BoxFit.fill,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.black,
                          child: const Icon(Icons.live_tv, color: Colors.white, size: 50),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  currentSeries.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff7379BA),
      appBar: AppBar(
        title: const Text(
          'Channel Profile',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color(0xff7379BA),
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.red))
          : _errorMessage != null
          ? Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            _errorMessage!,
            style: const TextStyle(color: Colors.red, fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ),
      )
          : SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Profile Header Section
            Image.asset(
              "assets/images/ban.jpg",
              fit: BoxFit.fill,
              width: double.infinity,
              height: 140,
            ),

            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      spreadRadius: 5,
                      offset: const Offset(0, 5),
                    ),
                  ],
                  color: Color(0xff7379BA),
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Row(
                  children: [
                    Container(

                      child: CircleAvatar(
                        backgroundImage: NetworkImage(_creatorProfile!.user.profileImg),
                        radius: 30,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(        _creatorProfile!.user.fullName, style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold,
                              color: Colors.white)),
                          Text("@" + "${_creatorProfile!.user.fullName}" + "Official",
                              style: TextStyle(color: Colors.white)),
                          Text( '${_creatorProfile!.user.subscribers} subscribers',
                              style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),

                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Container(
                width: double.infinity,
                height: 40,

                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      isSubscribed = !isSubscribed;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: isSubscribed ? Colors.white : Colors
                        .red,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                  ),
                  child: Text(
                    isSubscribed ? "Subscribed" : "Subscribe",
                    style: TextStyle(color: isSubscribed
                        ? Colors.black
                        : Colors.white),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            // Tabs for content
            DefaultTabController(
              length: 4, // Number of tabs for Movies, Shorts, Series, and Books
              child: Column(
                children: [
                  const TabBar(
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: Colors.red,

                    tabs: [
                      Tab(text: 'Movies'),
                      Tab(text: 'Shorts'),
                      Tab(text: 'Series'), // New Series Tab
                      Tab(text: 'Books'), // New Books Tab
                    ],
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.7, // Adjust height as needed
                    child: TabBarView(
                      children: [
                        // Movies Tab Content
                        _buildMoviesGrid(_creatorProfile!.content.movies),
                        // Shorts Tab Content
                        _buildShortsGrid(_creatorProfile!.content.shorts),
                        // Series Tab Content
                        _buildSeriesGrid(_creatorProfile!.content.series),
                        // Books Tab Content (initially empty)
                        const Center(child: Text('No books available.', style: TextStyle(color: Colors.grey))),
                      ],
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