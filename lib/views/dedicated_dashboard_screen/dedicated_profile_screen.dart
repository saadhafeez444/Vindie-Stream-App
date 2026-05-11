import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'dedicated_person_screen.dart';
import 'dedicatent_screen.dart';


class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}


class _DashboardScreenState extends State<DashboardScreen> {
  List<VideoContent> videos = [
    VideoContent(title: "The Lover", views: 1, likes: 0, comments: 0, imageUrl: "assets/images/roma1.jpg"),
    VideoContent(title: "Me Before You", views: 1, likes: 0, comments: 0, imageUrl: "assets/images/mebeforeyou.jpg"),
    VideoContent(title: "Follow Our Heart", views: 3, likes: 0, comments: 0, imageUrl: "assets/images/roma3.jpg"),

    VideoContent(title: "The Lover", views: 1, likes: 0, comments: 0, imageUrl: "assets/images/roma1.jpg"),
    VideoContent(title: "Me Before You", views: 1, likes: 0, comments: 0, imageUrl: "assets/images/mebeforeyou.jpg"),
    VideoContent(title: "Follow Our Heart", views: 3, likes: 0, comments: 0, imageUrl: "assets/images/roma3.jpg"),

  ];

  void _increaseLike(int index) {
    setState(() {
      videos[index].likes += 1;
      videos[index].isLiked = true;
    });
  }

  void _increaseComment(int index) {
    setState(() {
      videos[index].comments += 1;
      videos[index].isCommented = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff6a11cb),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title:  Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage("assets/images/app_logo.png"),

              radius: 27,
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Text("Vindie Stream", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),

                Text("Total Subscribers 500", style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500, color: Colors.white)),
              ],
            ),
          ],
        ),
        // actions: [
        //   IconButton(
        //     icon: Icon(Icons.menu, color: Colors.white),
        //     onPressed: () {
        //       Scaffold.of(context).openEndDrawer();
        //     },
        //   ),
        // ],
        backgroundColor: Color(0xff6a11cb),
      ),
      endDrawer: buildDrawer(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Row(
                  //   children: [
                  //     CircleAvatar(
                  //       backgroundImage: AssetImage("assets/images/app_logo.png"),
                  //       radius: 30,
                  //     ),
                  //     SizedBox(width: 10),
                  //     Column(
                  //       crossAxisAlignment: CrossAxisAlignment.start,
                  //       mainAxisAlignment: MainAxisAlignment.center,
                  //       children: [
                  //
                  //         Text("Vindie Stream", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                  //
                  //         Text("Total Subscribers 500", style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500, color: Colors.white)),
                  //       ],
                  //     ),
                  //   ],
                  // ),
                  // IconButton(
                  //   icon: Icon(Icons.menu, color: Colors.white),
                  //   onPressed: () {
                  //     Scaffold.of(context).openEndDrawer();
                  //   },
                  // ),
                ],
              ),
              const SizedBox(height: 10),
              const Text("Channel analytics", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,
              color: Colors.white)),
              const SizedBox(height: 10),
              Row(
                children: [
                  _analyticsCard(title: "Views", value: "5895"),
                  const SizedBox(width: 10),
                  _analyticsCard(title: "Watch time (hours)", value: "5.7"),
                ],
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => DadicatedVideos()));
                },
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Latest published content", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,
                    color: Colors.white)),
                    GestureDetector(
                      onTap: (){
                        // Navigator.push(context, MaterialPageRoute(builder: (context) => DashboardScreen()));
                      },
                      child: Text("View All", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500,
                          color: Colors.white)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: videos.length,
                  itemBuilder: (context, index) {
                    return _videoCard(index);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget buildDrawer() {
    return Drawer(
      child: Container(
        color: Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Color(0xff6a11cb)),
              child: Text(
                'Filters',
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),
            ),
            ListTile(
              leading: Icon(Icons.filter_alt, color: Colors.white),
              title: Text("Free to me", style: TextStyle(color: Colors.black)),
              onTap: () {},
            ),
            ExpansionTile(
              title: Text("Genre", style: TextStyle(color: Colors.black)),
              children: [
                CheckboxListTile(
                  title: Text("Action", style: TextStyle(color: Colors.black)),
                  value: true,
                  onChanged: (val) {},
                ),
                CheckboxListTile(
                  title: Text("Drama", style: TextStyle(color: Colors.white)),
                  value: false,
                  onChanged: (val) {},
                ),
              ],
            ),
            ExpansionTile(
              title: Text("Video Quality", style: TextStyle(color: Colors.black)),
              children: [
                CheckboxListTile(
                  title: Text("4K UHD", style: TextStyle(color: Colors.black)),
                  value: true,
                  onChanged: (val) {},
                ),
              ],
            ),
            ExpansionTile(
              title: Text("Content Type", style: TextStyle(color: Colors.black)),
              children: [
                CheckboxListTile(
                  title: Text("Movies", style: TextStyle(color: Colors.black)),
                  value: true,
                  onChanged: (val) {},
                ),
                CheckboxListTile(
                  title: Text("TV Shows", style: TextStyle(color: Colors.black)),
                  value: false,
                  onChanged: (val) {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _analyticsCard({required String title, required String value}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Color(0xff7d2de3),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold,
            color: Colors.white)),
            const SizedBox(height: 5),
            Text(title, style: TextStyle(color: Colors.white, fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _videoCard(int index) {
    VideoContent video = videos[index];
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Color(0xff7d2de3),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(video.imageUrl, width: 60, height: 60, fit: BoxFit.fill),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(video.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold,
                color: Colors.white)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _iconButton(Icons.bar_chart, video.views, Colors.white, null),
              _iconButton(Icons.thumb_up, video.likes, video.isLiked ? Colors.blue : Colors.white, () => _increaseLike(index)),
              _iconButton(Icons.thumb_down, video.likes, video.isLiked ? Colors.blue : Colors.white, () => _increaseLike(index)),
              _iconButton(Icons.comment, video.comments, video.isCommented ? Colors.green : Colors.white, () => _increaseComment(index)),
              _iconButton(Icons.share, video.comments, video.isCommented ? Colors.green : Colors.white, () => _increaseComment(index)),
            ],
          ),
        ],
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
  String imageUrl;
  bool isLiked;
  bool isCommented;

  VideoContent({
    required this.title,
    required this.views,
    required this.likes,
    required this.comments,
    required this.imageUrl,
    this.isLiked = false,
    this.isCommented = false,
  });
}
