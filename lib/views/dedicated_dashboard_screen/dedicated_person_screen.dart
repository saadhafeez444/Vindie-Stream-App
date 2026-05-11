import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

import '../terms_and_conditions/terms_and_conditions.dart';
import '../upload_graphic_novels_mangas_screen/upload_graphic_novels_mangas_screen.dart';


class AddDetailsScreen extends StatefulWidget {
  @override
  _AddDetailsScreenState createState() => _AddDetailsScreenState();
}

class _AddDetailsScreenState extends State<AddDetailsScreen> {
  XFile? _selectedVideo;
  VideoPlayerController? _videoController;
  final ImagePicker _picker = ImagePicker();
  TextEditingController _captionController = TextEditingController();

  bool allowRemixing = true;
  bool paidPromotion = false;
  bool alteredContent =  true;
  bool commentsEnabled = false;
  String visibility = "Private";
  String selectedLocation = "None";
  String selectedAudience = "Not Selected";

  Future<void> _pickVideo(String type) async {
    final XFile? video = await _picker.pickVideo(source: ImageSource.gallery);

    if (video != null) {
      setState(() {
        _selectedVideo = video;
        _videoController?.dispose();
        _videoController = VideoPlayerController.file(File(video.path))
          ..initialize().then((_) {
            setState(() {});
          });

        // Print selected type (Can be used for further processing)
        print("Selected video type: $type");
      });
    }
  }

  Future<void> _showVideoOptionsDialog() async {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text("Select Video Type"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text("Trailer"),
                onTap: () {
                  Navigator.pop(context);
                  _pickVideo("Trailer");
                },
              ),
              ListTile(
                title: Text("Audio"),
                onTap: () {
                  Navigator.pop(context);
                  _pickVideo("Audio");
                },
              ),
              ListTile(
                title: Text("Trailer and Audio"),
                onTap: () {
                  Navigator.pop(context);
                  _pickVideo("Trailer and Audio");
                },
              ),
            ],
          ),
        );
      },
    );
  }




  /// Play Video in Full-Screen
  void _playVideo() {
    if (_videoController == null || !_videoController!.value.isInitialized)
      return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            VideoPlayerScreen(videoController: _videoController!),
      ),
    );
  }

  /// Show Selection Dialog
  void _showSelectionDialog(
      String title, List<String> options, Function(String) onSelect) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: options
              .map((option) => ListTile(
                    title: Text(option),
                    onTap: () {
                      setState(() => onSelect(option));
                      Navigator.pop(context);
                    },
                  ))
              .toList(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue.shade50,
        onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => UploadScreen()));
        }, child: Icon(Icons.cloud_upload, color: Color(0xff6a11cb),),),
      backgroundColor: Color(0xff6a11cb),
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back, color: Colors.white,)),
        title: Text("Upload Screen", style: TextStyle(
        color: Colors.white
      ),), backgroundColor: Color(0xff6a11cb),),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            GestureDetector(
              onTap: _showVideoOptionsDialog,
              child: Container(
                height: 200,
                decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12)),
                child: Stack(
                  children: [
                    if (_selectedVideo != null &&
                        _videoController != null &&
                        _videoController!.value.isInitialized)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: AspectRatio(
                          aspectRatio: _videoController!.value.aspectRatio,
                          child: VideoPlayer(_videoController!),
                        ),
                      )
                    else
                      Center(child: Text("Tap to select video")),
                    if (_selectedVideo != null)
                      Positioned(
                        bottom: 10,
                        right: 10,
                        child: IconButton(
                          icon: Icon(Icons.play_circle_fill,
                              color: Colors.white, size: 50),
                          onPressed: _playVideo,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Text("Video Caption" , style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),),
            SizedBox(height: 6,),

            Container(
              width: double.infinity,
              height: 98,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12)
              ),
              child: TextField(
                keyboardType: TextInputType.multiline,
                maxLines: 4,
                minLines: 1,
                controller: _captionController,
                style: TextStyle(color: Colors.black),
                decoration: InputDecoration(

                  hintText: "Caption your video",
                  hintStyle: TextStyle(
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                    fontSize: 14,
                  ),
                  border: InputBorder.none,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Colors.transparent, // Border color is black
                      width: 0.5, // Border width is 0.5px
                    ),
                  ),
                  // Border when the TextField is focused
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Colors.transparent, // Default color (theme-based)
                      width: 0.5, // Border width remains 0.5px
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 10),

            /// Visibility Selection
            ListTile(
              leading: Icon(Icons.lock, color: Colors.white,),
              title: Text("Visibility", style: TextStyle(color: Colors.white),),
              subtitle: Text(visibility,style: TextStyle(color: Colors.white),),
              onTap: () => _showSelectionDialog(
                  "Select Visibility",
                  ["Private", "Public", "Unlisted"],
                  (value) => visibility = value),
              trailing: Icon(Icons.arrow_forward_ios, size: 14,color: Colors.white), ),


            /// Location Selection
            ListTile(
              leading: Icon(Icons.location_on, color: Colors.white,),
              title: Text("Location",style: TextStyle(color: Colors.white),),
              subtitle: Text(selectedLocation,style: TextStyle(color: Colors.white),),
              onTap: () => _showSelectionDialog(
                  "Select Location",
                  ["New York", "London", "Paris", "Tokyo"],
                  (value) => selectedLocation = value),
              trailing: Icon(Icons.arrow_forward_ios, size: 14, color: Colors.white,),
            ),

            /// Audience Selection
            ListTile(
              leading: Icon(Icons.people, color: Colors.white,),
              title: Text("Select Audience",style: TextStyle(color: Colors.white),),
              subtitle: Text(selectedAudience,style: TextStyle(color: Colors.white),),
              onTap: () => _showSelectionDialog(
                  "Select Audience",
                  ["Kids", "Teens", "Adults"],
                  (value) => selectedAudience = value),
              trailing: Icon(Icons.arrow_forward_ios, size: 14, color: Colors.white,),
            ),

            Divider(),

            /// Toggle Buttons
            SwitchListTile(
              title: Text("Allow video and audio remixing",style: TextStyle(color: Colors.white),),
              value: allowRemixing,
              onChanged: (value) => setState(() => allowRemixing = value),
              activeColor: Colors.cyan, // Prominent with purple
              activeTrackColor: Colors.cyanAccent, // Bright track color for visibility
              inactiveThumbColor: Colors.white, // Keeps it neutral when off
              inactiveTrackColor: Colors.grey,
            ),
            SwitchListTile(
              title: Text("Add paid promotion label",style: TextStyle(color: Colors.white),),
              value: paidPromotion,
              onChanged: (value) => setState(() => paidPromotion = value),
              activeColor: Colors.cyan, // Prominent with purple
              activeTrackColor: Colors.cyanAccent, // Bright track color for visibility
              inactiveThumbColor: Colors.white, // Keeps it neutral when off
              inactiveTrackColor: Colors.grey,
            ),
            SwitchListTile(
              title: Text("Altered Content",style: TextStyle(color: Colors.white),),
              value: alteredContent,
              onChanged: (value) => setState(() => alteredContent = value),
              activeColor: Colors.cyan, // Prominent with purple
              activeTrackColor: Colors.cyanAccent, // Bright track color for visibility
              inactiveThumbColor: Colors.white, // Keeps it neutral when off
              inactiveTrackColor: Colors.grey,
            ),

            /// Comments Toggle
            SwitchListTile(
              title: Text("Comments",style: TextStyle(color: Colors.white),),
              subtitle: Text(commentsEnabled ? "On" : "Off",style: TextStyle(color: Colors.white),),
              value: commentsEnabled,
              onChanged: (value) => setState(() => commentsEnabled = value),
              activeColor: Colors.cyan, // Prominent with purple
              activeTrackColor: Colors.cyanAccent, // Bright track color for visibility
              inactiveThumbColor: Colors.white, // Keeps it neutral when off
              inactiveTrackColor: Colors.grey,
            ),

            /// Beautiful Comments UI
            if (commentsEnabled)
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(10)),
                child: Column(
                  children: [
                    _commentItem("User123", "🔥 Amazing video!",
                        "assets/images/Ellipse 308.png"),
                    _commentItem("Alice", "💖 Love this content!",
                        "assets/images/Rectangle 1092.png"),
                    _commentItem("Bob", "Keep it up! 👍",
                        "assets/images/Ellipse 304.png"),
                  ],
                ),
              ),

            SizedBox(height: 20),

            /// Beautiful Upload Button
            Center(
              child: Container(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: Colors.blue.shade50,

                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                  ),
                  onPressed: () {
                    if (_selectedVideo != null) {
                      // Navigate to Terms and Conditions screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => TermsScreen()),
                      );
                    } else {
                      // Show Snackbar if no video is uploaded
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Please upload a video before proceeding."),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }


                  },
                  child: Text("Upload Video",
                      style: TextStyle(fontSize: 18, color: Colors.black)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Beautiful Comment Item
  Widget _commentItem(String username, String comment, String avatarUrl) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Container(
        padding: EdgeInsets.all(10),
        color: Color(0xff7d2de3),
        child: Row(
          children: [
            CircleAvatar(backgroundImage: AssetImage(avatarUrl)),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(username, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                  Text(comment, style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Full-Screen Video Player
class VideoPlayerScreen extends StatelessWidget {
  final VideoPlayerController videoController;

  VideoPlayerScreen({required this.videoController});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        child: Icon(
            videoController.value.isPlaying ? Icons.pause : Icons.play_arrow),
        onPressed: () {
          if (videoController.value.isPlaying) {
            videoController.pause();
          } else {
            videoController.play();
          }
        },
      ),
      backgroundColor: Colors.white,
      body: Center(
        child: AspectRatio(
          aspectRatio: videoController.value.aspectRatio,
          child: VideoPlayer(videoController),
        ),
      ),
    );
  }
}
