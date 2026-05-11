import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:video_player/video_player.dart';
import 'dart:io';

import '../dashboard_screen/dashboard_screen.dart';
import '../episode_screen_one/episode_screen_one.dart';
import '../upload_video_screen_third/upload_video_screen_third.dart';


//
// class UploadEpisodeScreen extends StatefulWidget {
//   @override
//   _UploadEpisodeScreenState createState() => _UploadEpisodeScreenState();
// }
//
// class _UploadEpisodeScreenState extends State<UploadEpisodeScreen> {
//   File? videoFile;
//   File? audioFile;
//   File? trailerFile;
//   File? subtitleFile;
//
//   VideoPlayerController? videoController;
//   AudioPlayer? audioPlayer;
//   TextEditingController _numberController = TextEditingController();
//
//   @override
//   void dispose() {
//     videoController?.dispose();
//     audioPlayer?.dispose();
//     super.dispose();
//   }
//
//   Future<void> pickFile(String type) async {
//     final result = await FilePicker.platform.pickFiles(
//       type: type == 'subtitle'
//           ? FileType.custom
//           : type == 'audio'
//           ? FileType.audio
//           : FileType.video,
//       allowedExtensions: type == 'subtitle' ? ['srt', 'vtt'] : null,
//     );
//
//     if (result != null && result.files.isNotEmpty && result.files.single.path != null) {
//       final path = result.files.single.path!;
//       setState(() {
//         switch (type) {
//           case 'video':
//             videoFile = File(path);
//             videoController?.dispose();
//             videoController = VideoPlayerController.file(videoFile!)
//               ..initialize().then((_) {
//                 setState(() {});
//               });
//             break;
//           case 'audio':
//             audioFile = File(path);
//             audioPlayer?.dispose();
//             audioPlayer = AudioPlayer();
//             // audioPlayer!.setFilePath(audioFile!.path);
//             break;
//           case 'trailer':
//             trailerFile = File(path);
//             break;
//           case 'subtitle':
//             subtitleFile = File(path);
//             break;
//         }
//       });
//     }
//   }
//
//
//   Widget buildMediaRow({
//     required String title,
//     required String type,
//     required File? file,
//     required VoidCallback onPlay,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//           child: Text(
//             title,
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//         ),
//         Row(
//           children: [
//             GestureDetector(
//               onTap: onPlay,
//               child: Container(
//                 width: MediaQuery.of(context).size.width * 0.35,
//                 height: 100,
//                 margin: EdgeInsets.only(left: 20, right: 10, bottom: 10),
//                 decoration: BoxDecoration(
//                   color: Color(0xffEBEBF5),
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(color: Colors.grey),
//                 ),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Image.asset(
//                       type == 'video' ? "assets/images/Frame.png" :
//                       type == 'trailer'
//                           ? "assets/images/video-circle.png"
//                           : type == 'audio'
//                           ? "assets/images/Frame (1).png"
//                           : type == 'subtitle'
//                           ? "assets/images/Frame (1).png"
//                           : "assets/images/video-circle.png",
//                       width: 40,
//                       color: Colors.grey,
//                     ),
//                     SizedBox(height: 10),
//                     Text(
//                       file == null
//                           ? 'Add ${type[0].toUpperCase()}${type.substring(1)}'
//                           : '${type[0].toUpperCase()}${type.substring(1)} Selected',
//                       style: TextStyle(fontSize: 16, color: Colors.grey),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             Container(
//               height: 100,
//               width: MediaQuery.of(context).size.width * 0.35,
//               margin: EdgeInsets.only(right: 20, bottom: 10),
//               decoration: BoxDecoration(
//                 color: Colors.grey[200],
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(color: Colors.grey),
//               ),
//               child: IconButton(
//                 icon: Icon(Icons.add),
//                 onPressed: () => pickFile(type),
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
//
//   void playVideo() {
//     if (videoController != null && videoController!.value.isInitialized) {
//       videoController!.play();
//     }
//   }
//
//   void playAudio() {
//     if (audioPlayer != null) {
//       // audioPlayer!.play();
//     }
//   }
//
//   void playTrailer() {
//     // Implement trailer playback if needed
//   }
//
//   void viewSubtitle() {
//     if (subtitleFile != null) {
//       // Implement subtitle viewing if needed
//     }
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       bottomNavigationBar: Container(
//         color: Colors.white,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//                 width: MediaQuery.of(context).size.width * 0.9,
//                 height: 61,
//                 child: ElevatedButton(onPressed: (){
//
//                 }, child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text("Continue", style: TextStyle(color: Colors.white),),
//                   ],
//                 ),
//                   style: ElevatedButton.styleFrom(
//                       backgroundColor: Color(0xff7379BA),
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(14)
//                       )
//                   ),
//                 )),
//             SizedBox(height: 8,),
//           ],
//         ),
//       ),
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         title: Text('Upload Episode'),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//               child: Text(
//                 'Episode Name',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//             ),
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//               child: TextField(
//                 controller: _numberController,
//                 decoration: InputDecoration(
//                   labelText: 'Add Episode Number or name',
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//               ),
//             ),
//             buildMediaRow(
//               title: 'Upload Video',
//               type: 'video',
//               file: videoFile,
//               onPlay: playVideo,
//             ),
//             buildMediaRow(
//               title: 'Upload Audio',
//               type: 'audio',
//               file: audioFile,
//               onPlay: playAudio,
//             ),
//             buildMediaRow(
//               title: 'Upload Trailer',
//               type: 'trailer',
//               file: trailerFile,
//               onPlay: playTrailer,
//             ),
//             buildMediaRow(
//               title: 'Upload Subtitle',
//               type: 'subtitle',
//               file: subtitleFile,
//               onPlay: viewSubtitle,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


class UploadEpisodeScreen extends StatefulWidget {
  @override
  _UploadEpisodeScreenState createState() => _UploadEpisodeScreenState();
}

class _UploadEpisodeScreenState extends State<UploadEpisodeScreen> {
  File? videoFile;
  File? audioFile;
  File? trailerFile;
  File? subtitleFile;

  VideoPlayerController? videoController;
  AudioPlayer? audioPlayer;
  TextEditingController _numberController = TextEditingController();

  @override
  void dispose() {
    videoController?.dispose();
    audioPlayer?.dispose();
    super.dispose();
  }

  Future<void> pickFile(String type) async {
    final result = await FilePicker.platform.pickFiles(
      type: type == 'subtitle'
          ? FileType.custom
          : type == 'audio'
          ? FileType.audio
          : FileType.video,
      allowedExtensions: type == 'subtitle' ? ['srt', 'vtt'] : null,
    );

    if (result != null && result.files.isNotEmpty && result.files.single.path != null) {
      final path = result.files.single.path!;
      setState(() {
        switch (type) {
          case 'video':
            videoFile = File(path);
            videoController?.dispose();
            videoController = VideoPlayerController.file(videoFile!)
              ..initialize().then((_) {
                setState(() {});
              });
            break;
          case 'audio':
            audioFile = File(path);
            audioPlayer?.dispose();
            audioPlayer = AudioPlayer();
            // audioPlayer!.setFilePath(audioFile!.path);
            break;
          case 'trailer':
            trailerFile = File(path);
            break;
          case 'subtitle':
            subtitleFile = File(path);
            break;
        }
      });
    }
  }


  Widget buildMediaRow({
    required String title,
    required String type,
    required File? file,
    required VoidCallback onPlay,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Text(
            title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        Row(
          children: [
            GestureDetector(
              onTap: onPlay,
              child: Container(
                width: MediaQuery.of(context).size.width * 0.35,
                height: 100,
                margin: EdgeInsets.only(left: 20, right: 10, bottom: 10),
                decoration: BoxDecoration(
                  color: Color(0xffEBEBF5),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      type == 'video' ? "assets/images/Frame.png" :
                      type == 'trailer'
                          ? "assets/images/video-circle.png"
                          : type == 'audio'
                          ? "assets/images/Frame (1).png"
                          : type == 'subtitle'
                          ? "assets/images/Frame (1).png"
                          : "assets/images/video-circle.png",
                      width: 40,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 10),
                    Text(
                      file == null
                          ? 'Add ${type[0].toUpperCase()}${type.substring(1)}'
                          : '${type[0].toUpperCase()}${type.substring(1)} Selected',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              height: 100,
              width: MediaQuery.of(context).size.width * 0.35,
              margin: EdgeInsets.only(right: 20, bottom: 10),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey),
              ),
              child: IconButton(
                icon: Icon(Icons.add),
                onPressed: () => pickFile(type),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void playVideo() {
    if (videoController != null && videoController!.value.isInitialized) {
      videoController!.play();
    }
  }

  void playAudio() {
    if (audioPlayer != null) {
      // audioPlayer!.play();
    }
  }

  void playTrailer() {
    // Implement trailer playback if needed
  }

  void viewSubtitle() {
    if (subtitleFile != null) {
      // Implement subtitle viewing if needed
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        color: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
                width: MediaQuery.of(context).size.width * 0.9,
                height: 61,
                child: ElevatedButton(onPressed: (){

                }, child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Continue", style: TextStyle(color: Colors.white),),
                  ],
                ),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff7379BA),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)
                      )
                  ),
                )),
            SizedBox(height: 8,),
          ],
        ),
      ),
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Upload Episode'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Text(
                'Episode Name',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: TextField(
                controller: _numberController,
                decoration: InputDecoration(
                  labelText: 'Add Episode Number or name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            buildMediaRow(
              title: 'Upload Video',
              type: 'video',
              file: videoFile,
              onPlay: playVideo,
            ),
            buildMediaRow(
              title: 'Upload Audio',
              type: 'audio',
              file: audioFile,
              onPlay: playAudio,
            ),
            buildMediaRow(
              title: 'Upload Trailer',
              type: 'trailer',
              file: trailerFile,
              onPlay: playTrailer,
            ),
            buildMediaRow(
              title: 'Upload Subtitle',
              type: 'subtitle',
              file: subtitleFile,
              onPlay: viewSubtitle,
            ),
            Container(
                width: MediaQuery.of(context).size.width * 0.9,
                height: 61,
                child: ElevatedButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => EpisdoesScreenone()));
                }, child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Add another episode", style: TextStyle(color: Colors.white),),
                  ],
                ),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff7379BA),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)
                      )
                  ),
                )),
          ],
        ),
      ),
    );
  }
}