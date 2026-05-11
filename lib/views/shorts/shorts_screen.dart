// import 'package:flutter/material.dart';
// import 'package:share_plus/share_plus.dart';
// class ShortsScreen extends StatefulWidget {
//   @override
//   _ShortsScreenState createState() => _ShortsScreenState();
// }
//
// class _ShortsScreenState extends State<ShortsScreen> {
//   List<Reel> reels = [
//
//     Reel(
//       profileImage: 'assets/images/Rectangle 1092.png',
//       userName: 'john_doe',
//       reelImage: 'assets/images/reel2.jpg',
//       description: 'Exploring the wonders of nature!',
//       likes: 420,
//       comments: 110,
//       bookmarks: 30,
//     ),
//     Reel(
//       profileImage: 'assets/images/Ellipse 304.png',
//       userName: 'emilyrose',
//       reelImage: 'assets/images/reel3.jpg',
//       description: 'Sunset vibes and good energy!',
//       likes: 890,
//       comments: 143,
//       bookmarks: 57,
//     ),
//     Reel(
//       profileImage: 'assets/images/Ellipse 308.png',
//       userName: 'emilyrose',
//       reelImage: 'assets/images/reel4.jpg',
//       description: 'Sunset vibes and good energy!',
//       likes: 890,
//       comments: 143,
//       bookmarks: 57,
//     ),
//     Reel(
//       profileImage: 'assets/images/Ellipse 308.png',
//       userName: 'marysnyder',
//       reelImage: 'assets/images/reel1.jpg',
//       description: 'Join me on a journey of tranquility and self-discovery...',
//       likes: 1300,
//       comments: 217,
//       bookmarks: 88,
//     ),
//     Reel(
//       profileImage: 'assets/images/Rectangle 1092.png',
//       userName: 'john_doe',
//       reelImage: 'assets/images/reel2.jpg',
//       description: 'Exploring the wonders of nature!',
//       likes: 420,
//       comments: 110,
//       bookmarks: 30,
//     ),
//     Reel(
//       profileImage: 'assets/images/Ellipse 304.png',
//       userName: 'emilyrose',
//       reelImage: 'assets/images/reel3.jpg',
//       description: 'Sunset vibes and good energy!',
//       likes: 890,
//       comments: 143,
//       bookmarks: 57,
//     ),
//     Reel(
//       profileImage: 'assets/images/Ellipse 308.png',
//       userName: 'emilyrose',
//       reelImage: 'assets/images/reel4.jpg',
//       description: 'Sunset vibes and good energy!',
//       likes: 890,
//       comments: 143,
//       bookmarks: 57,
//     ),
//
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: PageView.builder(
//         scrollDirection: Axis.vertical,
//         itemCount: reels.length,
//         itemBuilder: (context, index) {
//           return ReelItem(reel: reels[index]);
//         },
//       ),
//     );
//   }
// }
//
// class ReelItem extends StatefulWidget {
//   final Reel reel;
//
//   ReelItem({required this.reel});
//
//   @override
//   _ReelItemState createState() => _ReelItemState();
// }
//
// class _ReelItemState extends State<ReelItem> {
//   bool isLiked = false;
//   bool isBookmarked = false;
//   bool isCommented = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         // Background Reel Image
//         Positioned.fill(
//           child: Image.asset(widget.reel.reelImage, fit: BoxFit.cover),
//         ),
//         // Gradient Overlay for Better Visibility
//         Positioned.fill(
//           child: Container(
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.bottomCenter,
//                 end: Alignment.topCenter,
//                 colors: [
//                   Colors.black.withOpacity(0.6),
//                   Colors.transparent,
//                 ],
//               ),
//             ),
//           ),
//         ),
//         // Top Bar
//         Positioned(
//           top: 40,
//           left: 10,
//           right: 10,
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               // Icon(Icons.arrow_back, color: Colors.white, size: 28),
//               IconButton(onPressed: (){
//                 Navigator.pop(context);
//               }, icon: Icon(Icons.arrow_back, color: Colors.white,
//               size: 28,)),
//               Text("Shorts", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
//               Icon(Icons.more_vert, color: Colors.white, size: 28),
//             ],
//           ),
//         ),
//         // Icons & Interactions
//         Positioned(
//           bottom: 80,
//           right: 15,
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.end,
//             children: [
//               // Like Button
//               IconButton(
//                 icon: Icon(
//                   isLiked ? Icons.favorite : Icons.favorite_border,
//                   color: isLiked ? Colors.red : Colors.white,
//                   size: 32,
//                 ),
//                 onPressed: () {
//                   setState(() {
//                     isLiked = !isLiked;
//                     widget.reel.likes += isLiked ? 1 : -1;
//                   });
//                 },
//               ),
//               Text("${widget.reel.likes}", style: TextStyle(color: Colors.white)),
//
//               // Comment Button
//               SizedBox(height: 12),
//               IconButton(
//                 icon: Icon(
//                   isCommented ? Icons.chat_bubble : Icons.chat_bubble_outline,
//                   color: isCommented ? Colors.blue : Colors.white,
//                   size: 30,
//                 ),
//                 onPressed: () {
//                   setState(() {
//                     isCommented = !isCommented;
//                     widget.reel.comments += isCommented ? 1 : -1;
//                   });
//                 },
//               ),
//               Text("${widget.reel.comments}", style: TextStyle(color: Colors.white)),
//
//               // Share Button
//               SizedBox(height: 12),
//               IconButton(
//                 icon: Icon(Icons.share, color: Colors.white, size: 30),
//                 onPressed: () {
//                   Share.share("Check out this amazing reel: ${widget.reel.description}");
//                 },
//               ),
//               Text("Share", style: TextStyle(color: Colors.white)),
//
//               // Bookmark Button
//               SizedBox(height: 12),
//               IconButton(
//                   icon: Icon(
//                   isBookmarked ? Icons.bookmark : Icons.bookmark_border,
//                   color: isBookmarked ? Colors.yellow : Colors.white,
//                   size: 30,
//                 ),
//                 onPressed: () {
//                   setState(() {
//                     isBookmarked = !isBookmarked;
//                     widget.reel.bookmarks += isBookmarked ? 1 : -1;
//                   });
//                 },
//               ),
//               Text("${widget.reel.bookmarks}", style: TextStyle(color: Colors.white)),
//             ],
//           ),
//         ),
//         // User Details & Description
//         Positioned(
//           bottom: 20,
//           left: 10,
//           child: Row(
//             children: [
//               CircleAvatar(
//                 backgroundImage: AssetImage(widget.reel.profileImage),
//                 radius: 24,
//               ),
//               SizedBox(width: 10),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("@${widget.reel.userName}", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
//                   SizedBox(height: 4),
//                   Text(widget.reel.description, style: TextStyle(color: Colors.white, fontSize: 14)),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// // Model Class for Reels
// class Reel {
//   String profileImage;
//   String userName;
//   String reelImage;
//   String description;
//   int likes;
//   int comments;
//   int bookmarks;
//
//   Reel({
//     required this.profileImage,
//     required this.userName,
//     required this.reelImage,
//     required this.description,
//     required this.likes,
//     required this.comments,
//     required this.bookmarks,
//   });
// }
