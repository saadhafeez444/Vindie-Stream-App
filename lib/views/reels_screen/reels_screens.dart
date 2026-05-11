
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:share_plus/share_plus.dart';
import 'package:vindie_stream/views/reels_screen/upload_reel_screen.dart';
import '../shorts_screen/shorts_screen.dart';
import 'detail_reel.dart';



class ReelsScreens extends StatelessWidget {
  final List<Map<String, String>> stories = [
    {'image': 'https://randomuser.me/api/portraits/women/1.jpg', 'name': 'Your story'},
    {'image': 'https://randomuser.me/api/portraits/women/2.jpg', 'name': '@bernice_j'},
    {'image': 'https://randomuser.me/api/portraits/men/3.jpg', 'name': '@santiago18'},
    {'image': 'https://randomuser.me/api/portraits/women/4.jpg', 'name': '@alic3ray'},
    {'image': 'https://randomuser.me/api/portraits/women/1.jpg', 'name': 'Your story'},
    {'image': 'https://randomuser.me/api/portraits/women/2.jpg', 'name': '@bernice_j'},
    {'image': 'https://randomuser.me/api/portraits/men/3.jpg', 'name': '@santiago18'},
    {'image': 'https://randomuser.me/api/portraits/women/4.jpg', 'name': '@alic3ray'},
  ];

  final List<Map<String, dynamic>> posts = [
    {
      'profileImg' : "assets/images/Ellipse 308.png",
      'username': "@harry_lee",
      'time': "25 min ago",
      'image': "https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0",
      'likes': 98,
      'bookmarks': 14,
    },
    {
      'profileImg' : "assets/images/Rectangle 1092.png",
      'username': "@jessica_doe",
      'time': "40 min ago",
      'image': "https://images.unsplash.com/photo-1517935706615-2717063c2225",
      'likes': 120,
      'bookmarks': 24,
    },
    {
      'profileImg' : "assets/images/Ellipse 304.png",
      'username': "@mark_smith",
      'time': "1 hr ago",
      'image': "https://images.unsplash.com/photo-1523474253046-8cd2748b5fd2",
      'likes': 87,
      'bookmarks': 9,
    },

    {
      'profileImg' : "assets/images/Ellipse 308.png",
      'username': "@harry_lee",
      'time': "25 min ago",
      'image': "https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0",
      'likes': 98,
      'bookmarks': 14,
    },
    {
      'profileImg' : "assets/images/Rectangle 1092.png",
      'username': "@jessica_doe",
      'time': "40 min ago",
      'image': "https://images.unsplash.com/photo-1517935706615-2717063c2225",
      'likes': 120,
      'bookmarks': 24,
    },
    {
      'profileImg' : "assets/images/Ellipse 304.png",
      'username': "@mark_smith",
      'time': "1 hr ago",
      'image': "https://images.unsplash.com/photo-1523474253046-8cd2748b5fd2",
      'likes': 87,
      'bookmarks': 9,
    },

    {
      'profileImg' : "assets/images/Ellipse 308.png",
      'username': "@harry_lee",
      'time': "25 min ago",
      'image': "https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0",
      'likes': 98,
      'bookmarks': 14,
    },
    {
      'profileImg' : "assets/images/Rectangle 1092.png",
      'username': "@jessica_doe",
      'time': "40 min ago",
      'image': "https://images.unsplash.com/photo-1517935706615-2717063c2225",
      'likes': 120,
      'bookmarks': 24,
    },
    {
      'profileImg' : "assets/images/Ellipse 304.png",
      'username': "@mark_smith",
      'time': "1 hr ago",
      'image': "https://images.unsplash.com/photo-1523474253046-8cd2748b5fd2",
      'likes': 87,
      'bookmarks': 9,
    },

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue.shade50,
        onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => UploadReelScreen()));
        }, child: Icon(Icons.cloud_upload, color: Color(0xff6a11cb),),),
      backgroundColor: Color(0xff6a11cb),
      appBar: AppBar(
        title: Text("Reels Screen", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Color(0xff6a11cb),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back, color: Colors.white,)),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: stories.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    GestureDetector(
                      onTap : (){
                  // Navigator.push(context, MaterialPageRoute(builder: (context) => ShortsScreen(
                  //   shorts: [],
                  // )));
                },
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 8),
                        padding: EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                        ),
                        child: CircleAvatar(
                          radius: 30,
                          backgroundImage: NetworkImage(stories[index]['image']!),
                        ),
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(stories[index]['name']!, style: TextStyle(
                        color: Colors.white,
                        fontSize: 12, fontWeight: FontWeight.bold)),
                  ],
                );
              },
            ),
          ),
          Divider( color: Colors.white,),
          // PostWidget(),
          Expanded(
            child: ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                return PostWidget(post: posts[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class PostWidget extends StatefulWidget {
  final Map<String, dynamic> post;

  PostWidget({required this.post});

  @override
  _PostWidgetState createState() => _PostWidgetState();
}

class _PostWidgetState extends State<PostWidget> {
  bool isLiked = false;
  bool isBookmarked = false;
  late int likeCount;
  late int bookmarkCount;
  final player = AudioPlayer();
  bool isPlaying = false;

  @override
  void initState() {
    super.initState();
    likeCount = widget.post['likes'];
    bookmarkCount = widget.post['bookmarks'];
  }

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likeCount += isLiked ? 1 : -1;
    });
  }

  void toggleBookmark() {
    setState(() {
      isBookmarked = !isBookmarked;
      bookmarkCount += isBookmarked ? 1 : -1;
    });
  }

  void playPauseMusic() async {
    if (isPlaying) {
      await player.pause();
    } else {
      await player.play(UrlSource("https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3"));
    }
    setState(() {
      
      isPlaying = !isPlaying;
    });
  }

  void sharePost() {
    Share.share("Check out this awesome post! 🚴\nhttps://yourapp.com/post123");
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => ReelScreen(
                        profileImage : widget.post['profileImg'], postImage: widget.post['image'],
                    )));
                  },
                  child: Image.asset(widget.post['profileImg'], width: 40, height: 40,)),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.post['username'], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16,
                  color: Colors.white)),
                  Text(widget.post['time'], style: TextStyle(color: Colors.white, fontSize: 12,)),
                ],
              ),
              Spacer(),
              Icon(Icons.more_horiz, color: Colors.white),
            ],
          ),
          SizedBox(height: 10),
          GestureDetector(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => ReelScreen(
                profileImage : widget.post['profileImg'], postImage: widget.post['image'],
              )));
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                widget.post['image'],
                height: 300,
                width: double.infinity,
                fit: BoxFit.fill,
              ),
            ),
          ),
          SizedBox(height: 10),

          // Music Player
          GestureDetector(
            onTap: playPauseMusic,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(15),
              ),
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
              child: Row(
                children: [
                  Icon(Icons.music_note, color: Colors.white),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Black Eyes Blue", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      Text("Corey Taylor", style: TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                  Spacer(),
                  Icon(isPlaying ? Icons.pause : Icons.play_arrow, color: Colors.white, size: 30),
                ],
              ),
            ),
          ),
          SizedBox(height: 10),

          // Reaction Buttons
          Row(
            children: [
              GestureDetector(
                onTap: toggleLike,
                child: ReactionButton(
                  icon: Icons.favorite,
                  color: isLiked ? Colors.red : Colors.white,
                  label: likeCount.toString(),
                ),
              ),
              GestureDetector(
                onTap: sharePost,
                child: ReactionButton(
                  icon: Icons.share,
                  color: Colors.white,
                  label: "Share",
                ),
              ),
              Spacer(),
              GestureDetector(
                onTap: toggleBookmark,
                child: ReactionButton(
                  icon: Icons.bookmark,
                  color: isBookmarked ? Colors.yellow : Colors.white,
                  label: bookmarkCount.toString(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ReactionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;

  ReactionButton({required this.icon, required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        SizedBox(width: 5),
        Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        SizedBox(width: 15),
      ],
    );
  }
}
