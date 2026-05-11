import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../episode_screen_one/episode_screen_one.dart';
import '../upload_series_screen/upload_series_screen.dart' hide EpisdoesScreenone;




// class SeasonsScreenone extends StatelessWidget {
//   final List<Map<String, dynamic>> seasons = [
//     {
//       "title": "Gen V – Season 1",
//       "image":
//       "https://image.tmdb.org/t/p/w500/8Vt6mWEReuy4Of61Lnj5Xj704m8.jpg" ,
//       "seasonTitle": "Season 1",
//       "episodes": "Add Episodes",
//       "youtubeUrl": "https://www.youtube.com/watch?v=cqGjhVJWtEg",
//     },
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Color(0xfff9f9fb),
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//         title: Text(
//           "Seasons",
//           style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//         actions: [
//           Padding(
//             padding: EdgeInsets.only(right: 16),
//             child: Text("3/5",
//                 style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
//           )
//         ],
//       ),
//       backgroundColor: Color(0xfff9f9fb),
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: ListView(
//           children: [
//             ...seasons.map((season) {
//               return GestureDetector(
//                 onTap: () {
//                   Navigator.push(context, MaterialPageRoute(builder: (context) => EpisdoesScreenone()));
//                 },
//                 child: Container(
//                   margin: EdgeInsets.only(bottom: 16),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(12),
//                     color: Colors.white,
//                   ),
//                   child: Row(
//                     children: [
//                       ClipRRect(
//                         borderRadius: BorderRadius.only(
//                           topLeft: Radius.circular(12),
//                           bottomLeft: Radius.circular(12),
//                         ),
//                         child: Image.network(
//                           season['image'],
//                           width: 150,
//                           height: 205,
//                           fit: BoxFit.fill,
//                         ),
//                       ),
//                       SizedBox(width: 12),
//                       Expanded(
//                         child: Padding(
//                           padding: EdgeInsets.symmetric(vertical: 16),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(season['seasonTitle'],
//                                   style: TextStyle(
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.bold)),
//                               SizedBox(height: 4),
//                               Text(season['episodes'],
//                                   style: TextStyle(
//                                       fontSize: 12, color: Colors.grey)),
//                             ],
//                           ),
//                         ),
//                       ),
//                       Icon(Icons.more_vert, color: Colors.grey),
//                       SizedBox(width: 12),
//                     ],
//                   ),
//                 ),
//               );
//             }).toList(),
//             GestureDetector(
//               onTap: () {
//                 // Navigator.push(context, MaterialPageRoute(builder: (context) => EpisdoesScreenone()));
//                 Navigator.push(context, MaterialPageRoute(builder: (context) => UploadSeriesScreen()));
//               },
//               child: Container(
//                 width: double.infinity,
//                 padding: EdgeInsets.symmetric(vertical: 30),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade300),
//                   borderRadius: BorderRadius.circular(12),
//                   color: Colors.white,
//                 ),
//                 child: Column(
//                   children: [
//                     Icon(Icons.add, size: 28, color: Colors.grey),
//                     SizedBox(height: 4),
//                     Text("Add Season",
//                         style: TextStyle(
//                             fontSize: 12, color: Colors.grey.shade600)),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class MoviePlayerScreen extends StatefulWidget {
  final String url;

  const MoviePlayerScreen({super.key, required this.url});

  @override
  State<MoviePlayerScreen> createState() => _MoviePlayerScreenState();
}

class _MoviePlayerScreenState extends State<MoviePlayerScreen> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    final videoId = YoutubePlayer.convertUrlToId(widget.url)!;
    _controller = YoutubePlayerController(
      initialVideoId: videoId,
      flags: YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Watch Movie"),
        backgroundColor: Colors.black,
      ),
      body: YoutubePlayer(
        controller: _controller,
        showVideoProgressIndicator: true,
      ),
    );
  }
}


