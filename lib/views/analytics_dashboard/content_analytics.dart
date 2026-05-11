import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'viewers_analytics_screen.dart';
import 'analytics_dashboard.dart';
import 'overview_analytics_screen.dart';


class ContentScreen extends StatefulWidget {
  @override
  _ContentScreenState createState() => _ContentScreenState();
}

class _ContentScreenState extends State<ContentScreen> {
  String selectedTimeRange = "7 days";
  String selectedFilter = "Most views";
  bool showUpdateCard = true;
  final List<String> timeRanges = ["7 days", "28 days", "60 days", "365 days"];
  final List<String> filters = ["Most views", "Most new viewers", "Most likes", "New"];

  final Map<String, List<Map<String, dynamic>>> postsData = {
    "7 days": [
      {"title": "Video On Nature", "views": 2306, "date": "Feb 18", "video": "assets/videos/video2.mp4"},
      {"title": "Natural Beauty", "views": 2158, "date": "Feb 19", "video": "assets/videos/video2.mp4"},
      {"title": "Vindie Stream Video", "views": 2105, "date": "Dec 12, 2024", "video": "assets/videos/video2.mp4"},
      {"title": "You Are My Love", "views": 154, "date": "1w ago", "video": "assets/videos/video2.mp4"},
      {"title": "Graphic Novels", "views": 83, "date": "1mo ago", "video": "assets/videos/video2.mp4"},
    ],
    "28 days": [
      {"title": "Mountain Trek", "views": 5400, "date": "Jan 22", "video": "assets/videos/video2.mp4"},
      {"title": "Street Music", "views": 4500, "date": "Feb 1", "video": "assets/videos/video2.mp4"},
      {"title": "Lake View", "views": 3900, "date": "Jan 28", "video": "assets/videos/video2.mp4"},
    ],
  };

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          title: Text("Analytics Screen",style: TextStyle(color: Colors.black,
          fontWeight: FontWeight.bold,)
            ,),
          centerTitle: true,
          bottom: TabBar(
            labelColor: Colors.black, // Active tab text color
            unselectedLabelColor: Colors.black54, // Inactive tab text color
            indicatorColor: Colors.black, // Line below selected tab
            tabs: const [
              Tab(text: "Overview"),
              Tab(text: "Content"),
              Tab(text: "Viewers"),
              Tab(text: "Followers"),
            ],
          )
        ),
        body: TabBarView(
          children: [
            AnalyticsScreenOverView(),
            _buildContentScreen(),
            // Center(child: Text("Viewers Screen")),
            GenderStatsWidget(
              genderData: [
                {"label": "Male", "percentage": 70, "color": const Color(0xFF64B5F6)},
                {"label": "Female", "percentage": 20, "color": const Color(0xFFF48FB1)},
                {"label": "Other", "percentage": 10, "color": const Color(0xFFA5D6A7)},
              ],
              ageData: [
                {"label": "Above 20", "percentage": 40, "color": const Color(0xFF64B5F6)},
                {"label": "Below 20", "percentage": 30, "color": const Color(0xFFF48FB1)},
                {"label": "Other", "percentage": 30, "color": const Color(0xFFA5D6A7)},
              ],
              locationData: [
                {"label": "Pakistan", "percentage": 60, "color": const Color(0xFF64B5F6)},
                {"label": "USA", "percentage": 15, "color": const Color(0xFFF48FB1)},
                {"label": "UK", "percentage": 15, "color":  Colors.blue},
                {"label": "Other", "percentage": 25, "color": const Color(0xFFA5D6A7)},
              ],
            ),
            FollowersAnalyticsStatsWidget(
              genderData: [
                {"label": "Male", "percentage": 80, "color": const Color(0xFF64B5F6)},
                {"label": "Female", "percentage": 15, "color": const Color(0xFFF48FB1)},
                {"label": "Other", "percentage": 5, "color": const Color(0xFFA5D6A7)},
              ],
              ageData: [
                {"label": "Above 20", "percentage": 40, "color": const Color(0xFF64B5F6)},
                {"label": "Below 20", "percentage": 30, "color": const Color(0xFFF48FB1)},
                {"label": "Other", "percentage": 30, "color": const Color(0xFFA5D6A7)},
              ],
              locationData: [
                {"label": "Pakistan", "percentage": 60, "color": const Color(0xFF64B5F6)},
                {"label": "USA", "percentage": 15, "color": const Color(0xFFF48FB1)},
                {"label": "Other", "percentage": 25, "color": const Color(0xFFA5D6A7)},
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContentScreen() {
    return Column(
      children: [
        // if (showUpdateCard)
        //   Padding(
        //     padding: const EdgeInsets.all(8.0),
        //     child: Card(
        //       elevation: 0,
        //       color: Colors.white10,
        //       child: ListTile(
        //         title: Text("Update to 'Posts'", style: TextStyle(color: Colors.white),),
        //         subtitle: Text(
        //           style: TextStyle(color: Colors.white),
        //           "As part of our updates, this section has been removed. You can view posts on the 'Profile' page.",
        //         ),
        //         trailing: IconButton(
        //           icon: Icon(Icons.close, color: Colors.white,),
        //           onPressed: () {
        //             setState(() {
        //               showUpdateCard = false;
        //             });
        //           },
        //         ),
        //       ),
        //     ),
        //   ),
        _buildTimeFilterTabs(),
        _buildFilterSelector(),
        Expanded(child: _buildPostList()),
      ],
    );
  }

  Widget _buildTimeFilterTabs() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: timeRanges.map((timeRange) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedTimeRange = timeRange;
              });
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              decoration: BoxDecoration(
                color: selectedTimeRange == timeRange ? Colors.black : Colors.grey[300],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                timeRange,
                style: TextStyle(
                  color: selectedTimeRange == timeRange ? Colors.white : Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFilterSelector() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((filter) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedFilter = filter;
              });
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              decoration: BoxDecoration(
                color: selectedFilter == filter ? Colors.black : Colors.grey[300],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                filter,
                style: TextStyle(
                  color: selectedFilter == filter ? Colors.white : Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }


  Widget _buildPostList() {
    List<Map<String, dynamic>> posts = postsData[selectedTimeRange] ?? [];

    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        var post = posts[index];
        return Card(
          elevation: 0,
          color: Color(0xffF7F8FA),
          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            contentPadding: EdgeInsets.all(8),
            leading: Text("${index + 1}", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black)),
            title: Text(post["title"], style: TextStyle(color: Colors.black),),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${post["views"]} views in the last 7 days\nPosted on ${post["date"]}", style: TextStyle(color: Colors.black),),
                SizedBox(height: 8),
                _buildVideoPlayer(post["video"], ),
                // VideoPlayerWidget(videoUrl: posts[index]["video"]!),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildVideoPlayer(String videoPath) {
    return Container(
      height: 180,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: Color(0xffF7F8FA)),
      child: ChewieWidget(videoPath: videoPath),
    );
  }
}


class ChewieWidget extends StatefulWidget {
  final String videoPath;

  const ChewieWidget({required this.videoPath, Key? key}) : super(key: key);

  @override
  _ChewieWidgetState createState() => _ChewieWidgetState();
}

class _ChewieWidgetState extends State<ChewieWidget> {
  VideoPlayerController? _videoController;
  ChewieController? _chewieController;
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  Future<void> _initializePlayer() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      _videoController = VideoPlayerController.asset(widget.videoPath);
      await _videoController!.initialize();

      setState(() {
        _chewieController = ChewieController(
          videoPlayerController: _videoController!,
          autoPlay: false,
          looping: false,
        );
        _isLoading = false;
      });
    } catch (e) {
      debugPrint("Error loading video: $e");
      setState(() {
        _isLoading = false;
        _hasError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_hasError || _videoController == null || !_videoController!.value.isInitialized) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error, color: Colors.red, size: 40),
            const SizedBox(height: 10),
            const Text("Failed to load video", style: TextStyle(color: Colors.red)),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _initializePlayer,
              child: const Text("Retry"),
            ),
          ],
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(12), // Rounded border
      child: Chewie(controller: _chewieController!),
    );
  }

  @override
  void dispose() {
    _videoController?.dispose();
    _chewieController?.dispose();
    super.dispose();
  }
}




