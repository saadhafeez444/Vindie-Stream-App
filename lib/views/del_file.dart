// // Place this at the top of your file or in a separate file if you prefer
// import 'dart:convert';
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:share_plus/share_plus.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:video_player/video_player.dart';
// import 'package:vindie_stream/views/series_api_screen/series_api_screen.dart';
//
// import 'package:vindie_stream/views/shorts_screen/shorts_screen.dart' hide CustomActionButton, Series;
//
// import '../widgets/action_button.dart';
// import 'log_in/log_in.dart';
//
//
//
// class Series {
//   String id;
//   String title;
//   String description;
//   String videoType;
//   String creator;
//   List<Season> seasons;
//   DateTime createdAt;
//   DateTime updatedAt;
//   int v;
//
//   Series({
//     required this.id,
//     required this.title,
//     required this.description,
//     required this.videoType,
//     required this.creator,
//     required this.seasons,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.v,
//   });
//
//   factory Series.fromJson(Map<String, dynamic> json) => Series(
//     id: json["_id"],
//     title: json["title"],
//     description: json["description"],
//     videoType: json["videoType"],
//     creator: json["creator"],
//     seasons: List<Season>.from(json["seasons"].map((x) => Season.fromJson(x))),
//     createdAt: DateTime.parse(json["createdAt"]),
//     updatedAt: DateTime.parse(json["updatedAt"]),
//     v: json["__v"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "_id": id,
//     "title": title,
//     "description": description,
//     "videoType": videoType,
//     "creator": creator,
//     "seasons": List<dynamic>.from(seasons.map((x) => x.toJson())),
//     "createdAt": createdAt.toIso8601String(),
//     "updatedAt": updatedAt.toIso8601String(),
//     "__v": v,
//   };
// }
//
// class Season {
//   int seasonNumber;
//   String seasonPoster;
//   List<Episode> episodes;
//
//   Season({
//     required this.seasonNumber,
//     required this.seasonPoster,
//     required this.episodes,
//   });
//
//   factory Season.fromJson(Map<String, dynamic> json) => Season(
//     seasonNumber: json["seasonNumber"],
//     seasonPoster: json["seasonPoster"],
//     episodes: List<Episode>.from(json["episodes"].map((x) => Episode.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "seasonNumber": seasonNumber,
//     "seasonPoster": seasonPoster,
//     "episodes": List<dynamic>.from(episodes.map((x) => x.toJson())),
//   };
// }
//
// class Episode {
//   int episodeNumber;
//   String episodePoster;
//   String videoUrl;
//   dynamic trailerUrl;
//   List<dynamic> episodeDetails;
//   List<dynamic> views;
//   List<dynamic> likes;
//   List<dynamic> dislikes;
//   List<dynamic> shares;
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
//   factory Episode.fromJson(Map<String, dynamic> json) => Episode(
//     episodeNumber: json["episodeNumber"],
//     episodePoster: json["episodePoster"],
//     videoUrl: json["videoUrl"],
//     trailerUrl: json["trailerUrl"],
//     episodeDetails: List<dynamic>.from(json["episodeDetails"].map((x) => x)),
//     views: List<dynamic>.from(json["views"].map((x) => x)),
//     likes: List<dynamic>.from(json["likes"].map((x) => x)),
//     dislikes: List<dynamic>.from(json["dislikes"].map((x) => x)),
//     shares: List<dynamic>.from(json["shares"].map((x) => x)),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "episodeNumber": episodeNumber,
//     "episodePoster": episodePoster,
//     "videoUrl": videoUrl,
//     "trailerUrl": trailerUrl,
//     "episodeDetails": List<dynamic>.from(episodeDetails.map((x) => x)),
//     "views": List<dynamic>.from(views.map((x) => x)),
//     "likes": List<dynamic>.from(likes.map((x) => x)),
//     "dislikes": List<dynamic>.from(dislikes.map((x) => x)),
//     "shares": List<dynamic>.from(shares.map((x) => x)),
//   };
// }
// class WatchlistActionItem {
//   final String iconPath;
//   final String label;
//   final VoidCallback onTap;
//   final Color? iconColor;
//
//   const WatchlistActionItem(this.iconPath, this.label, {required this.onTap, this.iconColor});
// }
//
// class WatchlistActions extends StatelessWidget {
//   final List<WatchlistActionItem> actions;
//
//   const WatchlistActions({Key? key, required this.actions}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: const Color(0xffE3E4F1),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: actions
//             .map(
//               (item) => Expanded(
//             child: GestureDetector(
//               onTap: item.onTap,
//               child: _buildActionItem(item.iconPath, item.label, item.iconColor),
//             ),
//           ),
//         )
//             .toList(),
//       ),
//     );
//   }
//
//   Widget _buildActionItem(String icon, String label, Color? iconColor) {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Image.asset(
//           icon,
//           width: 24,
//           height: 24,
//           color: iconColor ?? const Color(0xff7379BA),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           label,
//           style: const TextStyle(
//             fontSize: 14,
//             color: Color(0xff7379BA),
//             fontWeight: FontWeight.w400,
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// // The main series detail screen with integrated logic
// class SeriesDetailScreen extends StatefulWidget {
//   final Series series;
//
//   const SeriesDetailScreen({Key? key, required this.series}) : super(key: key);
//
//   @override
//   _SeriesDetailScreenState createState() => _SeriesDetailScreenState();
// }
//
// class _SeriesDetailScreenState extends State<SeriesDetailScreen> {
//   Episode? _currentEpisode;
// // Add this to your initState() method
//
//
// // Corrected _switchVideo function
//   void _switchVideo(Episode episode) async {
//     await _controller.pause();
//     setState(() {
//       isPlaying = false;
//       _currentEpisode = episode; // Update the current episode
//     });
//     await _controller.dispose();
//     _controller = VideoPlayerController.networkUrl(Uri.parse(episode.videoUrl));
//     _initializeVideoPlayerFuture = _controller.initialize();
//     _controller.setLooping(true);
//     await _initializeVideoPlayerFuture;
//     _controller.play();
//     setState(() {
//       isPlaying = true;
//     });
//     _checkLikeDislikeStatus(); // Re-check like/dislike status for the new episode
//   }
//   void _switchVideoUrl(String url) async {
//     await _controller.pause();
//     setState(() {
//       isPlaying = false;
//     });
//     await _controller.dispose();
//     _controller = VideoPlayerController.networkUrl(Uri.parse(url));
//     _initializeVideoPlayerFuture = _controller.initialize();
//     _controller.setLooping(true);
//     await _initializeVideoPlayerFuture;
//     _controller.play(); // Auto-play the new video
//     setState(() {
//       isPlaying = true;
//     });
//   }
//   late VideoPlayerController _controller;
//   late Future<void> _initializeVideoPlayerFuture;
//   bool isPlaying = false;
//   int selectedTabIndex = 0;
//
//   String? _currentUserId;
//   bool _isSubscribed = false;
//   bool _isLiked = false;
//   bool _isDisliked = false;
//
//   @override
//   void initState() {
//     super.initState();
//     final firstEpisode = widget.series.seasons.first.episodes.first;
//     _controller = VideoPlayerController.networkUrl(Uri.parse(firstEpisode.videoUrl));
//     _initializeVideoPlayerFuture = _controller.initialize();
//     _controller.setLooping(true);
//     _currentEpisode = widget.series.seasons.first.episodes.first;
//     _loadUserStatus();
//     _addVideoView();
//   }
//
//   Future<void> _loadUserStatus() async {
//     final prefs = await SharedPreferences.getInstance();
//     _currentUserId = prefs.getString('creatorId');
//     if (_currentUserId != null) {
//       _loadSubscriptionStatus(widget.series.creator);
//       _checkLikeDislikeStatus();
//     }
//   }
//
//   Future<void> _likeVideo() async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     final String? token = prefs.getString('token');
//
//     if (token == null || _currentUserId == null) {
//       _showLoginRequiredDialog(context);
//       return;
//     }
//
//     // Ensure an episode is currently playing before attempting to like it
//     if (_currentEpisode == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('No episode selected to like.')),
//       );
//       return;
//     }
//
//     setState(() {
//       _isLiked = !_isLiked;
//       _isDisliked = false;
//       if (_isLiked) {
//         _currentEpisode!.likes.add({'_id': _currentUserId});
//         _currentEpisode!.dislikes.removeWhere((dislike) => dislike['_id'] == _currentUserId);
//       } else {
//         _currentEpisode!.likes.removeWhere((like) => like['_id'] == _currentUserId);
//       }
//     });
//
//     // Use the episode ID, not the series ID
//     final String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/videos/${_currentEpisode!.episodeNumber}/like";
//
//     try {
//       final http.Response response = await http.post(
//         Uri.parse(apiUrl),
//         headers: {
//           'Content-Type': 'application/x-www-form-urlencoded',
//           'Authorization': 'Bearer $token',
//         },
//         body: {'videoType': 'series'}, // The videoType for episodes is usually 'episode' or 'video'
//       );
//
//       if (response.statusCode != 200) {
//         setState(() {
//           _isLiked = !_isLiked;
//           _checkLikeDislikeStatus();
//         });
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Failed to like video.')),
//         );
//       }
//     } catch (e) {
//       setState(() {
//         _isLiked = !_isLiked;
//         _checkLikeDislikeStatus();
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('An error occurred.')),
//       );
//     }
//   }
//
//   Future<void> _dislikeVideo() async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     final String? token = prefs.getString('token');
//
//     if (token == null || _currentUserId == null) {
//       _showLoginRequiredDialog(context);
//       return;
//     }
//
//     // Ensure an episode is currently playing
//     if (_currentEpisode == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('No episode selected to dislike.')),
//       );
//       return;
//     }
//
//     setState(() {
//       _isDisliked = !_isDisliked;
//       _isLiked = false;
//       if (_isDisliked) {
//         _currentEpisode!.dislikes.add({'_id': _currentUserId});
//         _currentEpisode!.likes.removeWhere((like) => like['_id'] == _currentUserId);
//       } else {
//         _currentEpisode!.dislikes.removeWhere((dislike) => dislike['_id'] == _currentUserId);
//       }
//     });
//
//     // Use the episode ID, not the series ID
//     final String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/videos/${_currentEpisode!.episodeNumber}/dislike";
//
//     try {
//       final http.Response response = await http.post(
//         Uri.parse(apiUrl),
//         headers: {
//           'Content-Type': 'application/x-www-form-urlencoded',
//           'Authorization': 'Bearer $token',
//         },
//         body: {'videoType': 'series'},
//       );
//
//       if (response.statusCode != 200) {
//         setState(() {
//           _isDisliked = !_isDisliked;
//           _checkLikeDislikeStatus();
//         });
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Failed to dislike video.')),
//         );
//       }
//     } catch (e) {
//       setState(() {
//         _isDisliked = !_isDisliked;
//         _checkLikeDislikeStatus();
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('An error occurred.')),
//       );
//     }
//   }
//
// // Corrected _checkLikeDislikeStatus to check the current episode
//   void _checkLikeDislikeStatus() {
//     if (_currentUserId != null && _currentEpisode != null) {
//       setState(() {
//         _isLiked = _currentEpisode!.likes.any((like) => like['_id'] == _currentUserId);
//         _isDisliked = _currentEpisode!.dislikes.any((dislike) => dislike['_id'] == _currentUserId);
//       });
//     } else {
//       setState(() {
//         _isLiked = false;
//         _isDisliked = false;
//       });
//     }
//   }
//
//   Future<void> _loadSubscriptionStatus(String creatorId) async {
//     if (_currentUserId != null) {
//       final prefs = await SharedPreferences.getInstance();
//       final isSubscribed = prefs.getBool('isSubscribed_$creatorId') ?? false;
//       setState(() {
//         _isSubscribed = isSubscribed;
//       });
//     }
//   }
//
//
//
//   void _togglePlayPause() {
//     setState(() {
//       if (_controller.value.isPlaying) {
//         _controller.pause();
//       } else {
//         _controller.play();
//       }
//       isPlaying = _controller.value.isPlaying;
//     });
//   }
//
//   Future<void> _toggleSubscription() async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     final String? token = prefs.getString('token');
//
//     if (token == null || _currentUserId == null) {
//       _showLoginRequiredDialog(context);
//       return;
//     }
//
//     setState(() {
//       _isSubscribed = !_isSubscribed;
//     });
//
//     try {
//       final response = await http.post(
//         Uri.parse('https://backend-vindie-stream.onrender.com/api/v1/users/toggle-subscription'),
//         headers: {
//           'Content-Type': 'application/json',
//           'Authorization': 'Bearer $token',
//         },
//         body: jsonEncode({'creatorId': widget.series.creator}),
//       );
//
//       if (response.statusCode != 200) {
//         setState(() {
//           _isSubscribed = !_isSubscribed;
//         });
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Failed to toggle subscription.')),
//         );
//       }
//     } catch (e) {
//       setState(() {
//         _isSubscribed = !_isSubscribed;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('An error occurred.')),
//       );
//     }
//   }
//
//
//
//   Future<void> _addToWatchlist() async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     final String? token = prefs.getString('token');
//
//     if (token == null) {
//       _showLoginRequiredDialog(context);
//       return;
//     }
//
//     const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/users/add-to-watchlist";
//
//     try {
//       final response = await http.post(
//         Uri.parse(apiUrl),
//         headers: {
//           'Content-Type': 'application/json',
//           'Authorization': 'Bearer $token',
//         },
//         body: json.encode({
//           'videoType': widget.series.videoType,
//           'videoId': widget.series.id,
//         }),
//       );
//
//       if (response.statusCode == 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Video added to watchlist successfully!')),
//         );
//       } else {
//         final Map<String, dynamic> errorResponse = json.decode(response.body);
//         final String errorMessage = errorResponse['message'] ?? 'Failed to add to watchlist.';
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Error: $errorMessage')),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Network Error: $e')),
//       );
//     }
//   }
//
//   Future<void> _shareVideo() async {
//     try {
//       final String shareText = 'Check out this series: ${widget.series.title}\n\n${widget.series.description}';
//       await Share.share(shareText, subject: 'Series from Vindie Stream');
//     } catch (e) {
//       print('Error sharing video: $e');
//     }
//   }
//
//   void _showLoginRequiredDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       barrierDismissible: true,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           backgroundColor: Colors.white,
//           title: const Text("Login Required"),
//           content: const Text("Create an account or log in to access more features."),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               child: const Text("Skip"),
//             ),
//             TextButton(
//               onPressed: () {
//                 Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SignInScreen()));
//               },
//               child: const Text("Login"),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   Future<void> _addVideoView() async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     final String? token = prefs.getString('token');
//     final String videoId = widget.series.id;
//
//     if (token == null) {
//       print('Authentication token not found.');
//       return;
//     }
//
//     final String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/videos/addVideo/$videoId";
//
//     try {
//       final response = await http.post(
//         Uri.parse(apiUrl),
//         headers: {
//           'Authorization': 'Bearer $token',
//           'Content-Type': 'application/x-www-form-urlencoded',
//         },
//         body: {'video': 'series'},
//       );
//
//       if (response.statusCode == 200) {
//         print('Video view added successfully. Status Code: ${response.statusCode}');
//       } else {
//         print('Failed to add video view. Status Code: ${response.statusCode}');
//         print('Response body: ${response.body}');
//       }
//     } catch (e) {
//       print('An error occurred while adding video view: $e');
//     }
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   Widget _buildTabContent() {
//     switch (selectedTabIndex) {
//       case 0:
//         return Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 8.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               ListTile(
//                 title: Text("Title", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
//                 subtitle: Text(widget.series.title),
//               ),
//               const SizedBox(height: 10),
//               ListTile(
//                 title: Text("Description", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
//                 subtitle: Text(widget.series.description),
//               ),
//             ],
//           ),
//         );
//
//       case 1:
//       // Trailer Tab
//         return Column(
//           children: widget.series.seasons.expand((season) => season.episodes).where((episode) => episode.trailerUrl != null).map((episode) {
//             return Padding(
//               padding: const EdgeInsets.symmetric(vertical: 8.0),
//               child: ElevatedButton(
//
//                 onPressed: () => _switchVideo(episode.trailerUrl!),
//                 child: Text('Play Trailer for Episode ${episode.episodeNumber}'),
//               ),
//             );
//           }).toList(),
//         );
//
//       case 2:
//       // Seasons Tab
//         return SizedBox(
//           height: 160,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: widget.series.seasons.length,
//             itemBuilder: (context, index) {
//               final season = widget.series.seasons[index];
//               return SeasonCard(
//                 seasonNumber: season.seasonNumber,
//                 posterUrl: season.seasonPoster,
//                 onTap: () {
//                   if (season.episodes.isNotEmpty) {
//                     _switchVideoUrl(season.episodes.first.videoUrl);
//                   }
//                 },
//               );
//             },
//           ),
//         );
//
//       case 3:
//       // Episodes Tab
//         final allEpisodes = widget.series.seasons.expand((season) => season.episodes).toList();
//         return GridView.builder(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: 3,
//             childAspectRatio: 0.7,
//           ),
//           itemCount: allEpisodes.length,
//           itemBuilder: (context, index) {
//             final episode = allEpisodes[index];
//             return EpisodeCard(
//               episodeNumber: episode.episodeNumber,
//               posterUrl: episode.episodePoster,
//               onTap: () => _switchVideoUrl(episode.videoUrl), // This is the key change
//             );
//           },
//         );
//
//       default:
//         return Container();
//     }
//   }
//
//   Widget _buildChoiceChips(List<String> options) {
//     return SizedBox(
//       width: double.infinity,
//       child: Wrap(
//         alignment: WrapAlignment.start,
//         spacing: 8.0,
//         children: options
//             .map((option) => ChoiceChip(
//           backgroundColor: Color(0xffE3E4F1),
//           label: Text(option),
//           selected: false,
//           onSelected: (_) {},
//         ))
//             .toList(),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final List<WatchlistActionItem> actions = [
//       WatchlistActionItem(
//         "assets/images/add-circle2.png",
//         "Watchlist",
//         onTap: () => _addToWatchlist(),
//       ),
//       WatchlistActionItem(
//         "assets/images/like.png",
//         "Like",
//         onTap: _likeVideo,
//         iconColor: _isLiked ? Colors.blue : const Color(0xff7379BA),
//       ),
//       WatchlistActionItem(
//         "assets/images/dislike.png",
//         "Dislike",
//         onTap: _dislikeVideo,
//         iconColor: _isDisliked ? Colors.blue : const Color(0xff7379BA),
//       ),
//       WatchlistActionItem(
//         "assets/images/Frame_share.png",
//         "Share",
//         onTap: _shareVideo,
//       ),
//       WatchlistActionItem(
//         "assets/images/donate_frame.png",
//         "Donate",
//         onTap: () => _showLoginRequiredDialog(context),
//       ),
//     ];
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: Text(
//           widget.series.title,
//           style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: Colors.white,
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             FutureBuilder(
//               future: _initializeVideoPlayerFuture,
//               builder: (context, snapshot) {
//                 if (snapshot.connectionState == ConnectionState.done) {
//                   return SizedBox(
//                     height: 250,
//                     width: double.infinity,
//                     child: AspectRatio(
//                       aspectRatio: _controller.value.aspectRatio,
//                       child: VideoPlayer(_controller),
//                     ),
//                   );
//                 } else {
//                   return const Center(child: CircularProgressIndicator());
//                 }
//               },
//             ),
//             const SizedBox(height: 10),
//             Center(
//               child: CustomActionButton(
//                 text: isPlaying ? "Pause" : "Play Now",
//                 width: MediaQuery.of(context).size.width * 0.91,
//                 iconAssetPath: isPlaying ? 'assets/images/pause.png' : 'assets/images/play.png',
//                 onPressed: _togglePlayPause,
//               ),
//             ),
//             const SizedBox(height: 15),
//             Center(
//               child: ToggleButtons(
//                 isSelected: List.generate(4, (index) => index == selectedTabIndex),
//                 onPressed: (index) {
//                   setState(() {
//                     selectedTabIndex = index;
//                   });
//                 },
//                 children: [
//                   // Your existing toggle button widgets
//                 ],
//               ),
//             ),
//             const SizedBox(height: 10),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: GestureDetector(
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => SpecificChannelPage(
//                         creatorId: widget.series.creator,
//                       ),
//                     ),
//                   );
//                 },
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         Image.asset('assets/images/Logo2.png', height: 50, width: 50),
//                         const SizedBox(width: 10),
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text('Vindie Stream'),
//                             const SizedBox(height: 3),
//                             const Text('965K'),
//                           ],
//                         ),
//                       ],
//                     ),
//                     Row(
//                       children: [
//                         CustomActionButton(
//                           text: _isSubscribed ? 'Subscribed' : 'Subscribe',
//                           onPressed: _toggleSubscription,
//                           width: MediaQuery.of(context).size.width * 0.37,
//                           backgroundColor: _isSubscribed ? const Color(0xff7379BA) : Colors.red,
//                           height: 50,
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(height: 10),
//             Center(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                 child: WatchlistActions(
//                   actions: actions,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 10),
//             _buildTabContent(),
//             const SizedBox(height: 7),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class EpisodeCard extends StatelessWidget {
//   final int episodeNumber;
//   final String posterUrl;
//   final VoidCallback onTap;
//
//   const EpisodeCard({
//     required this.episodeNumber,
//     required this.posterUrl,
//     required this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.all(4),
//         child: Column(
//           children: [
//             Expanded(
//               child: Container(
//                 width: 123,
//                 margin: const EdgeInsets.only(right: 12),
//                 decoration: BoxDecoration(
//                   color: Color(0xffF5F5F5),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     ClipRRect(
//                       borderRadius: BorderRadius.circular(8),
//                       child: Image.network(
//                         posterUrl,
//                         height: 100,
//                         width: 123,
//                         fit: BoxFit.fill,
//                         errorBuilder: (context, error, stackTrace) {
//                           return Container(
//                             height: 100,
//                             width: 123,
//                             color: Color(0xffF5F5F5),
//                             child: const Icon(Icons.error, color: Colors.black),
//                           );
//                         },
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                   ],
//                 ),
//               ),
//             ),
//             Text('Episode $episodeNumber'),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class SeasonCard extends StatelessWidget {
//   final int seasonNumber;
//   final String posterUrl;
//   final VoidCallback onTap;
//
//   const SeasonCard({
//     required this.seasonNumber,
//     required this.posterUrl,
//     required this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         width: 200,
//         margin: const EdgeInsets.only(right: 12),
//         child: Column(
//           children: [
//             Expanded(
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(8),
//                 child: Image.network(
//                   posterUrl,
//                   fit: BoxFit.cover,
//                   errorBuilder: (context, error, stackTrace) {
//                     return Container(
//                       color: Color(0xffF5F5F5),
//                       child: const Icon(Icons.error, color: Colors.black),
//                     );
//                   },
//                 ),
//               ),
//             ),
//             Text('Season $seasonNumber'),
//           ],
//         ),
//       ),
//     );
//   }
// }