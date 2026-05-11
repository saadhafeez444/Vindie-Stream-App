import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:file_picker/file_picker.dart';

class UploadReelScreen extends StatefulWidget {
  @override
  _UploadReelScreenState createState() => _UploadReelScreenState();
}

class _UploadReelScreenState extends State<UploadReelScreen> {
  final ImagePicker _picker = ImagePicker();
  List<File> mediaFiles = [];
  List<bool> isVideo = [];
  List<String> sourceType = [];

  Future<void> _openCamera({int? index}) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      setState(() {
        if (index != null) {
          mediaFiles[index] = File(image.path);
          sourceType[index] = 'camera';
        } else {
          mediaFiles.add(File(image.path));
          isVideo.add(false);
          sourceType.add('camera');
        }
      });
    }
  }

  Future<void> _openGallery({int? index}) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        if (index != null) {
          mediaFiles[index] = File(image.path);
          sourceType[index] = 'gallery';
        } else {
          mediaFiles.add(File(image.path));
          isVideo.add(false);
          sourceType.add('gallery');
        }
      });
    }
  }

  Future<void> _pickVideo({int? index}) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.video,
    );

    if (result != null) {
      setState(() {
        if (index != null) {
          mediaFiles[index] = File(result.files.single.path!);
          sourceType[index] = 'video';
        } else {
          mediaFiles.add(File(result.files.single.path!));
          isVideo.add(true);
          sourceType.add('video');
        }
      });
    }
  }

  void _onMediaTap(int index) {
    if (isVideo[index]) {
      _pickVideo(index: index);
    } else {
      if (sourceType[index] == 'camera') {
        _openCamera(index: index);
      } else if (sourceType[index] == 'gallery') {
        _openGallery(index: index);
      }
    }
  }

  void _playVideo(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VideoPlayerScreen(videoFile: mediaFiles[index]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff6a11cb),
      appBar: AppBar(
        leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back, color: Colors.white,)),
        backgroundColor: Color(0xff6a11cb),
        elevation: 0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.grid_on, color: Colors.white),
            Icon(Icons.bar_chart, color: Colors.white),
            GestureDetector(
              onTap: _pickVideo,
              child: Icon(Icons.video_library, color: Colors.white),
            ),
            GestureDetector(
              onTap: _openGallery,
              child: Icon(Icons.image, color: Colors.white),
            ),
            GestureDetector(
              onTap: _openCamera,
              child: Icon(Icons.camera_alt, color: Colors.white,),
            ),
          ],
        ),
      ),
      body: mediaFiles.isEmpty
          ? Center(
        child: Text("No media selected", style: TextStyle(fontSize: 18, color: Colors.white)),
      )
          : GridView.builder(
        padding: EdgeInsets.all(8),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: mediaFiles.length,
        itemBuilder: (context, index) {
          return AspectRatio(
            aspectRatio: 1, // Equal space for videos & images
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10), // Rounded corners
              child: isVideo[index]
                  ? VideoThumbnail(
                videoFile: mediaFiles[index],
                onTap: () => _onMediaTap(index),
                onPlay: () => _playVideo(index),
              )
                  : GestureDetector(
                onTap: () => _onMediaTap(index),
                child: Image.file(mediaFiles[index], fit: BoxFit.cover),
              ),
            ),
          );
        },
      ),
    );
  }
}

// Video Thumbnail with Play Button
class VideoThumbnail extends StatelessWidget {
  final File videoFile;
  final VoidCallback onTap;
  final VoidCallback onPlay;

  VideoThumbnail({required this.videoFile, required this.onTap, required this.onPlay});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        GestureDetector(
          onTap: onTap,
          child: VideoPreview(videoFile: videoFile),
        ),
        GestureDetector(
          onTap: onPlay,
          child: Icon(Icons.play_circle_fill, color: Colors.white, size: 50),
        ),
      ],
    );
  }
}

// Video Preview with Rounded Corners
class VideoPreview extends StatefulWidget {
  final File videoFile;
  VideoPreview({required this.videoFile});

  @override
  _VideoPreviewState createState() => _VideoPreviewState();
}

class _VideoPreviewState extends State<VideoPreview> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.file(widget.videoFile)
      ..initialize().then((_) {
        setState(() {});
      });
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10), // Rounded corners
      child: AspectRatio(
        aspectRatio: 1,
        child: _controller.value.isInitialized
            ? VideoPlayer(_controller)
            : Container(
          color: Colors.black,
          child: Center(child: CircularProgressIndicator()),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

// Full-Screen Video Player
class VideoPlayerScreen extends StatefulWidget {
  final File videoFile;
  VideoPlayerScreen({required this.videoFile});

  @override
  _VideoPlayerScreenState createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.file(widget.videoFile)
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
      });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: _controller.value.isInitialized
            ? AspectRatio(
          aspectRatio: _controller.value.aspectRatio,
          child: VideoPlayer(_controller),
        )
            : CircularProgressIndicator(),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        onPressed: () {
          setState(() {
            _controller.value.isPlaying ? _controller.pause() : _controller.play();
          });
        },
        child: Icon(
          _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
          color: Colors.black,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
