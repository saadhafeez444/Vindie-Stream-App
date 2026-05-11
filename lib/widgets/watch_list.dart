import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:video_player/video_player.dart';

import '../views/onboarding_screen/onboarding_screen.dart';
import 'package:vindie_stream/views/movies_api_screen/movies_api_screen.dart';


import '../../widgets/action_button.dart';
import '../views/shorts_screen/shorts_screen.dart' hide CustomActionButton;


// class WatchlistActionItem {
//   final String iconPath;
//   final String label;
//   final VoidCallback onTap;
//   final Color? iconColor;
//
//   WatchlistActionItem(this.iconPath, this.label, {required this.onTap, this.iconColor});
// }
//
// class WatchlistActionText extends StatelessWidget {
//   final List<WatchlistActionItem>? customItems;
//
//
//   const WatchlistActionText({Key? key, this.customItems}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final List<WatchlistActionItem> actions = customItems ?? [
//       WatchlistActionItem(
//         "assets/images/add-circle2.png",
//         "Watchlist",
//         onTap: () {
//           showDialog(
//             context: context,
//             barrierDismissible: true,
//             builder: (BuildContext context) {
//               return AlertDialog(
//                 backgroundColor: Colors.white,
//                 title: const Text("Login Required"),
//                 content: const Text("Create Account or Login to access more features."),
//                 actions: [
//                   TextButton(
//                     onPressed: () {
//                       Navigator.pop(context);
//                     },
//                     child: const Text("Skip", style: TextStyle(fontWeight: FontWeight.w700)),
//                   ),
//                   TextButton(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) =>  OnboardingScreen(),
//                         ),
//                       );
//                     },
//                     child: const Text("Login", style: TextStyle(fontWeight: FontWeight.w700)),
//                   ),
//                 ],
//               );
//             },
//           );
//         },
//       ),
//       WatchlistActionItem(
//         "assets/images/like.png",
//         "Like",
//         onTap: () {},
//       ),
//       WatchlistActionItem("assets/images/dislike.png", "Dislike",
//       onTap: (){},
//       ),
//       WatchlistActionItem("assets/images/Frame_share.png", "Share",
//       onTap: () {
//         showDialog(
//           context: context,
//           barrierDismissible: true,
//           builder: (BuildContext context) {
//             return AlertDialog(
//               backgroundColor: Colors.white,
//               title: Text("Login Required"),
//               content: Text("Create Account or Login to access more features."),
//               actions: [
//                 TextButton(
//                   onPressed: () {
//                     Navigator.pop(context);
//
//                   },
//                   child: Text("Skip", style: TextStyle(fontWeight: FontWeight.w700)),
//                 ),
//                 TextButton(
//                   onPressed: () {
//
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => OnboardingScreen(),
//                       ),
//                     );
//                   },
//                   child: Text("Login", style: TextStyle(fontWeight: FontWeight.w700)),
//                 ),
//               ],
//             );
//           },
//         );
//       }),
//       WatchlistActionItem("assets/images/donate_frame.png", "Donate", onTap: () {
//         showDialog(
//           context: context,
//           barrierDismissible: true,
//           builder: (BuildContext context) {
//             return AlertDialog(
//               backgroundColor: Colors.white,
//               title: Text("Login Required"),
//               content: Text("Create Account or Login to access more features."),
//               actions: [
//                 TextButton(
//                   onPressed: () {
//                     Navigator.pop(context);
//
//                   },
//                   child: Text("Skip", style: TextStyle(fontWeight: FontWeight.w700)),
//                 ),
//                 TextButton(
//                   onPressed: () {
//
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => OnboardingScreen(),
//                       ),
//                     );
//                   },
//                   child: Text("Login", style: TextStyle(fontWeight: FontWeight.w700)),
//                 ),
//               ],
//             );
//           },
//         );
//       }),
//     ];
//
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
//               child: _buildActionItem(context, item.iconPath, item.label),
//             ),
//           ),
//         )
//             .toList(),
//       ),
//     );
//   }
//
//   Widget _buildActionItem(BuildContext context, String icon, String label) {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         FittedBox(
//           child: Text(
//             overflow: TextOverflow.ellipsis,
//             maxLines: 1,
//             icon,
//             style: const TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.w400,
//               color: Color(0xff7379BA),
//             ),
//           ),
//         ),
//         const SizedBox(height: 4),
//         FittedBox(
//           child: Text(
//             label,
//             style: TextStyle(
//               fontSize: MediaQuery.of(context).size.width * 0.035,
//               color: const Color(0xff2C2D54),
//               fontWeight: FontWeight.w400,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
//
//
// class WatchlistActions extends StatelessWidget {
//   final List<WatchlistActionItem>? customItems;
//   final Movie movie; // Added the movie parameter
//
//   const WatchlistActions({Key? key, this.customItems, required this.movie}) : super(key: key);
//
//   // New method to handle the API call
//   Future<void> _addToWatchlist(BuildContext context) async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     final String? token = prefs.getString('token');
//
//     if (token == null) {
//       // User is not logged in, show the login dialog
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
//           'videoType': movie.videoType,
//           'videoId': movie.id,
//         }),
//       );
//
//       if (response.statusCode == 200) {
//         // Success
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Video added to watchlist successfully!')),
//         );
//         showDialog(
//           context: context,
//           builder: (BuildContext context) {
//             return AlertDialog(
//               backgroundColor: Colors.white,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16.0),
//               ),
//               title: const Text(
//                 'Success',
//                 style: TextStyle(fontWeight: FontWeight.bold),
//               ),
//               content: const Text(
//                 'Short has been uploaded Successfully',
//                 style: TextStyle(fontSize: 16),
//               ),
//               actions: [
//                 TextButton(
//                   onPressed: () {
//                     Navigator.of(context).pop(); // Dismiss the dialog
//
//                   },
//                   child: const Text(
//                     'Next',
//                     style: TextStyle(
//                       color: Colors.blue,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ],
//             );
//           },
//         );
//
//       } else {
//         // Handle API errors
//         final Map<String, dynamic> errorResponse = json.decode(response.body);
//         final String errorMessage = errorResponse['message'] ?? 'Failed to add to watchlist.';
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Error: $errorMessage')),
//         );
//       }
//     } catch (e) {
//       // Handle network errors
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Network Error: $e')),
//       );
//     }
//   }
//
//   // Helper function to show login dialog
//   void _showLoginRequiredDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       barrierDismissible: true,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           backgroundColor: Colors.white,
//           title: Text("Login Required"),
//           content: Text("Create Account or Login to access more features."),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               child: Text("Skip", style: TextStyle(fontWeight: FontWeight.w700)),
//             ),
//             TextButton(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => OnboardingScreen(),
//                   ),
//                 );
//               },
//               child: Text("Login", style: TextStyle(fontWeight: FontWeight.w700)),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//
// // Share movie
//   Future<void> _shareVideo(Movie movie) async {
//     try {
//       final String shareText = 'Check out this short video: ${movie.description}\n\n${movie.videoUrl}';
//       await Share.share(shareText, subject: 'Short Video from Vindie Stream');
//     } catch (e) {
//       print('Error sharing video: $e');
//     }
//   }
//   @override
//   Widget build(BuildContext context) {
//     final actions = customItems ?? _defaultActions(context);
//     Future<void> _shareVideo(Movie short) async {
//       try {
//         final String shareText = 'Check out this short video: ${short.description}\n\n${short.videoUrl}';
//         await Share.share(shareText, subject: 'Short Video from Vindie Stream');
//       } catch (e) {
//         print('Error sharing video: $e');
//       }
//     }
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
//               child: _buildActionItem(item.iconPath, item.label),
//             ),
//           ),
//         )
//             .toList(),
//       ),
//     );
//   }
//
//   Widget _buildActionItem(String icon, String label) {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Image.asset(
//           icon,
//           width: 24,
//           height: 24,
//           color: const Color(0xff7379BA),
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
//
//
//
//   List<WatchlistActionItem> _defaultActions(BuildContext context) => [
//     WatchlistActionItem(
//       "assets/images/add-circle2.png",
//       "Watchlist",
//       onTap: () {
//         // Call the new API method
//         _addToWatchlist(context);
//       },
//     ),
//     WatchlistActionItem(
//       "assets/images/like.png",
//       "Like",
//       onTap: () {
//         _showLoginRequiredDialog(context);
//       },
//     ),
//     WatchlistActionItem(
//       "assets/images/dislike.png",
//       "Dislike",
//       onTap: () {
//         _showLoginRequiredDialog(context);
//       },
//     ),
//     WatchlistActionItem(
//       "assets/images/Frame_share.png",
//       "Share",
//       onTap: () {
//         _shareVideo(movie);
//       },
//     ),
//     WatchlistActionItem(
//       "assets/images/donate_frame.png",
//       "Donate",
//       onTap: () {
//         _showLoginRequiredDialog(context);
//       },
//     ),
//   ];
// }




// Your existing WatchlistActionItem class
class WatchlistActionItem {
  final String iconPath;
  final String label;
  final VoidCallback onTap;
  final Color? iconColor;

  WatchlistActionItem(this.iconPath, this.label, {required this.onTap, this.iconColor});
}

// Corrected and simplified WatchlistActions widget
class WatchlistActions extends StatelessWidget {
  final List<WatchlistActionItem> actions;
  const WatchlistActions({Key? key, required this.actions}) : super(key: key);

  @override
  Widget build(BuildContext context) {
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
              child: _buildActionItem(item.iconPath, item.label, item.iconColor),
            ),
          ),
        )
            .toList(),
      ),
    );
  }

  Widget _buildActionItem(String icon, String label, Color? iconColor) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          icon,
          width: 24,
          height: 24,
          color: iconColor ?? const Color(0xff7379BA),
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
}













