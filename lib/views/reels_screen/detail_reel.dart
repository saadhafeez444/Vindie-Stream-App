import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

class ReelScreen extends StatefulWidget {
  final String profileImage;
  final String postImage;

  ReelScreen({required this.profileImage, required this.postImage});

  @override
  _ReelScreenState createState() => _ReelScreenState();
}

class _ReelScreenState extends State<ReelScreen> {
  bool isLiked = false;
  bool isBookmarked = false;
  int likeCount = 1300;
  int commentCount = 217;
  int bookmarkCount = 88;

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

  void sharePost() {
    Share.share("Check out this awesome reel! 📽️\nhttps://yourapp.com/reel123");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              widget.postImage,
              fit: BoxFit.cover,
            ),
          ),

          // Top Navigation
          Positioned(
            top: 40,
            left: 10,
            right: 10,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(onPressed: (){
                  Navigator.pop(context);
                }, icon: Icon(Icons.arrow_back, color: Colors.white, size: 30,)),
                Text("Reel", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                Icon(Icons.more_vert, color: Colors.white, size: 30),
              ],
            ),
          ),

          // Icons on the Right Side
          Positioned(
            right: 15,
            bottom: 100,
            child: Column(
              children: [
                // Like Button
                GestureDetector(
                  onTap: toggleLike,
                  child: Column(
                    children: [
                      Icon(Icons.favorite, color: isLiked ? Colors.red : Colors.white, size: 30),
                      SizedBox(height: 5),
                      Text("$likeCount", style: TextStyle(color: Colors.white, fontSize: 14)),
                    ],
                  ),
                ),
                SizedBox(height: 20),

                // Comment Button
                Column(
                  children: [
                    Icon(Icons.chat_bubble_outline, color: Colors.white, size: 30),
                    SizedBox(height: 5),
                    Text("$commentCount", style: TextStyle(color: Colors.white, fontSize: 14)),
                  ],
                ),
                SizedBox(height: 20),

                // Share Button
                GestureDetector(
                  onTap: sharePost,
                  child: Column(
                    children: [
                      Icon(Icons.share, color: Colors.white, size: 30),
                      SizedBox(height: 5),
                      Text("Share", style: TextStyle(color: Colors.white, fontSize: 14)),
                    ],
                  ),
                ),
                SizedBox(height: 20),

                // Bookmark Button
                GestureDetector(
                  onTap: toggleBookmark,
                  child: Column(
                    children: [
                      Icon(Icons.bookmark, color: isBookmarked ? Colors.yellow : Colors.white, size: 30),
                      SizedBox(height: 5),
                      Text("$bookmarkCount", style: TextStyle(color: Colors.white, fontSize: 14)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Bottom Section - Profile & Description
          Positioned(
            bottom: 30,
            left: 15,
            right: 15,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Profile Picture
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage(widget.profileImage),
                  ),
                ),
                SizedBox(width: 10),

                // User Info and Caption
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Text(
                            "@marysnyder",
                            style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 10),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(20)),
                            child: Text("Follow", style: TextStyle(color: Colors.white, fontSize: 14)),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Join me on a journey of tranquility and self-discovery through the ancient practice of yoga #SelfCare #Yoga",
                        style: TextStyle(color: Colors.white, fontSize: 14),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 5),
                      Text(
                        "🎵 Morgan Wallen — Spin You Around",
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
