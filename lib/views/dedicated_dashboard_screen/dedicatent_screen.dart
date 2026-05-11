import 'package:flutter/material.dart';
import '../complete_profile/analytics_screen/analytics_screen.dart';
import '../home_screen/one_by_one.dart';
import 'dedicated_person_screen.dart';



class DadicatedVideos extends StatefulWidget {
  const DadicatedVideos({super.key});

  @override
  State<DadicatedVideos> createState() => _DadicatedVideosState();
}

class _DadicatedVideosState extends State<DadicatedVideos> {
  List<VideoContent> videos = [
    VideoContent(title: "You Are My Love", views: 12, likes: 8, comments: 6, duration: "0:45", imageUrl: "assets/images/roma5.jpg"),

    VideoContent(title: "Me Before You", views: 1, likes: 7, comments: 3, duration: "0:12", imageUrl: "assets/images/mebeforeyou.jpg"),
    VideoContent(title: "Follow Our Heart", views: 5, likes: 34, comments: 5, duration: "0:56", imageUrl: "assets/images/roma3.jpg"),
    VideoContent(title: "Lovely", views: 7, likes: 15, comments: 5, duration: "1:77", imageUrl: "assets/images/roma4.jpg"),

    VideoContent(title: "The Lover", views: 3, likes: 3, comments: 1, duration: "0:30", imageUrl: "assets/images/roma1.jpg"),

    VideoContent(title: "Stay With Me", imageUrl: "assets/images/rom1.webp", views: 3, likes: 3, comments: 1, duration: "0:30",),
    VideoContent(title: "Story About You And Me", imageUrl: "assets/images/rom3.webp",views: 12, likes: 8, comments: 6, duration: "0:45",),
    VideoContent(title: "Love Of My Life", imageUrl: "assets/images/rom4.webp", views: 5, likes: 34, comments: 5, duration: "0:56",),
    VideoContent(title: "Siteling Home", imageUrl: "assets/images/rom5.jpg", views: 12, likes: 8, comments: 6, duration: "0:45",),
    VideoContent(title: "The Next Best Thing", imageUrl: "assets/images/rom1.jpg", views: 7, likes: 15, comments: 5, duration: "1:77",),


  ];

  List<VideoContent> shorts = [
    VideoContent(title: "Enchanted", views: 34, likes: 45, comments: 5, imageUrl: "assets/images/fantasy1.jpg"),
    VideoContent(title: "Song Of The Sea", views: 100, likes: 7, comments: 54, imageUrl: "assets/images/fantasy2.webp"),
    VideoContent(title: "Highlander", views: 5, likes: 6, comments: 0, imageUrl: "assets/images/fantasy3.jpg"),
    VideoContent(title: "Magic Flute", views: 0, likes: 0, comments: 43, imageUrl: "assets/images/fantasy4.jpg"),

    VideoContent(title: "A Question Of Faith", imageUrl: "assets/images/rel1.jpg",views: 34, likes: 45, comments: 5,),
    VideoContent(title: "Nothing Without God", imageUrl: "assets/images/rel2.jpg", views: 34, likes: 45, comments: 5,),
    VideoContent(title: "One Last Prayer", imageUrl: "assets/images/rel3.jpg", views: 34, likes: 45, comments: 5,),
    VideoContent(title: "Heaven Is For Real", imageUrl: "assets/images/rel4.jpg", views: 34, likes: 45, comments: 5,),
    VideoContent(title: "Miracles From Heaven", imageUrl: "assets/images/rel5.jpg", views: 34, likes: 45, comments: 5,),
    VideoContent(title: "Magic Flute", views: 0, likes: 0, comments: 43, imageUrl: "assets/images/fantasy4.jpg"),

  ];

  void _increaseLike(int index, bool isShort) {
    setState(() {
      if (isShort) {
        shorts[index].likes += 1;
        shorts[index].isLiked = true;
      } else {
        videos[index].likes += 1;
        videos[index].isLiked = true;
      }
    });
  }

  void _increaseComment(int index, bool isShort) {
    setState(() {
      if (isShort) {
        shorts[index].comments += 1;
        shorts[index].isCommented = true;
      } else {
        videos[index].comments += 1;
        videos[index].isCommented = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff6a11cb),
      appBar: AppBar(
        leading: IconButton(onPressed: ()
        {
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back, color: Colors.white,)),
        backgroundColor: Color(0xff6a11cb),
        elevation: 0,
        title: const Text("Vindie Stream", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
        actions: [
           IconButton(onPressed: (){
             Navigator.push(context, MaterialPageRoute(builder: (context) => AddDetailsScreen()));
           }, icon: Icon(Icons.add_circle_outline, color: Colors.white,))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,

                  children: [
                    _filterButton("Type"),
                    const SizedBox(height: 6),
                    _filterButton("Visibility"),
                    const SizedBox(height: 6),
                    _filterButton("Views"),
                    const SizedBox(height: 6),
                    _filterButton("Restrictions"),
                    const SizedBox(height: 6),
                  ],
                ),
              ),
              _sectionHeader("Videos"),
              SizedBox(
                height: 167,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: videos.length,
                  itemBuilder: (context, index) {
                    return _videoCard(index, false);
                  },
                ),
              ),
              const SizedBox(height: 20),
              _sectionHeader("Shorts"),
              Center(
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: List.generate(shorts.length, (index) => _shortCard(index)),
                ),
              ),
              SizedBox(height: 7,),
            ],
          ),
        ),
      ),
    );
  }

  Widget _filterButton(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5.0),
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => AnalyticsScreen()));
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue.shade50,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        child: Text(title, style: TextStyle(color: Colors.black)),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
          TextButton(onPressed: () {}, child: const Text("View all", style: TextStyle(color: Colors.white))),
        ],
      ),
    );
  }

  Widget _videoCard(int index, bool isShort) {
    VideoContent video = isShort ? shorts[index] : videos[index];
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 7, horizontal: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Color(0xff7d2de3),
        ),
        width: MediaQuery.of(context).size.width * 0.46,
        margin: const EdgeInsets.only(right: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(video.imageUrl, width: 180, height: 100, fit: BoxFit.fill),
                ),
                if (video.duration != null)
                  Positioned(
                    bottom: 5,
                    right: 5,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      color: Colors.black.withOpacity(0.7),
                      child: Text(
                          video.duration!, style: const TextStyle(color: Colors.white, fontSize: 12)),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 5),
            Text(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                video.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _iconButton(Icons.bar_chart, video.views, Colors.white, null),
                _iconButton(Icons.thumb_up, video.likes, video.isLiked ? Colors.blue : Colors.white, () => _increaseLike(index, isShort)),
                _iconButton(Icons.comment, video.comments, video.isCommented ? Colors.green : Colors.white, () => _increaseComment(index, isShort)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _shortCard(int index) {
    VideoContent short = shorts[index];
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreenVideo()));
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 7, horizontal: 6),
        width: MediaQuery.of(context).size.width * 0.46,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Color(0xff7d2de3),
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(short.imageUrl, width: 160, height: 200, fit: BoxFit.fill),
            ),
            const SizedBox(height: 5),
            Text(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                short.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _iconButton(Icons.bar_chart, short.views, Colors.white, null),
                _iconButton(Icons.thumb_up, short.likes, short.isLiked ? Colors.blue : Colors.white, () => _increaseLike(index, true)),
                _iconButton(Icons.comment, short.comments, short.isCommented ? Colors.green : Colors.white, () => _increaseComment(index, true)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _iconButton(IconData icon, int count, Color color, VoidCallback? onPressed) {
    return InkWell(
      onTap: onPressed,
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 5),
          Text("$count", style: TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}

class VideoContent {
  String title;
  int views;
  int likes;
  int comments;
  String? duration;
  String imageUrl;
  bool isLiked;
  bool isCommented;

  VideoContent({
    required this.title,
    required this.views,
    required this.likes,
    required this.comments,
    required this.imageUrl,
    this.duration,
    this.isLiked = false,
    this.isCommented = false,
  });
}
