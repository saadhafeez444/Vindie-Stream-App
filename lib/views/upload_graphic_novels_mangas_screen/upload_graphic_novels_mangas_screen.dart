import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pdfx/pdfx.dart';
import 'package:video_player/video_player.dart';
import '../reels_screen/upload_reel_screen.dart';


class UploadScreen extends StatefulWidget {
  @override
  _UploadScreenState createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  final ImagePicker _picker = ImagePicker();
  File? _selectedImage;
  File? _selectedVideo;
  File? _selectedDocument;
  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
      });
    }
  }

  Future<void> _pickVideo() async {
    final XFile? video = await _picker.pickVideo(source: ImageSource.gallery);
    if (video != null) {
      setState(() {
        _selectedVideo = File(video.path);
      });
    }
  }

  Future<void> _pickDocument() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['pdf']);
    if (result != null) {
      setState(() {
        _selectedDocument = File(result.files.single.path!);
      });
    }
  }

  void _playVideo() {
    if (_selectedVideo != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => VideoPlayerScreen(videoFile: _selectedVideo!)),
      );
    }
  }

  void _viewImage() {
    if (_selectedImage != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => FullScreenImageScreen(imageFile: _selectedImage!)),
      );
    }
  }

  void _viewPDF() {
    if (_selectedDocument != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => FullScreenPDFScreen(pdfFile: _selectedDocument!)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(0xff6a11cb),
        elevation: 0,
        title: Text("Upload Screen", style: TextStyle(color: Colors.white, )),
       leading: IconButton(onPressed: (){
         Navigator.pop(context);
       }, icon: Icon(Icons.arrow_back, color: Colors.white,)),
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            width: double.infinity,
            color: Color(0xff6a11cb),
            child: Column(
              children: [
                Icon(Icons.cloud_upload, size: 80, color: Colors.white),
                SizedBox(height: 8),
                Text("Upload Images, Videos and Files", style: TextStyle(color: Colors.white, fontSize: 16)),
              ],
            ),
          ),
          SizedBox(height: 20),
          Text("Upload", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          _buildUploadTile(
            icon: Icons.camera_alt,
            title: "Photo",
            subtitle: _selectedImage == null ? "Upload Photos" : "Selected Image",
            onTap: _pickImage,
            preview: _selectedImage != null ? Image.file(_selectedImage!, fit: BoxFit.cover) : null,
            onPreviewTap: _viewImage,
          ),
          _buildUploadTile(
            icon: Icons.video_camera_back,
            title: "Video",
            subtitle: _selectedVideo == null ? "Upload Mangas" : "Selected Video",
            onTap: _pickVideo,
            preview: _selectedVideo != null
                ? Stack(
              alignment: Alignment.center,
              children: [
                VideoPreview(videoFile: _selectedVideo!),
                Icon(Icons.play_circle_fill, color: Colors.white, size: 50),
              ],
            )
                : null,
            onPreviewTap: _playVideo,
          ),
          _buildUploadTile(
            icon: Icons.insert_drive_file,
            title: "Documents",
            subtitle: _selectedDocument == null ? "Upload Graphic Novels" : "Selected PDF",
            onTap: _pickDocument,
            preview: _selectedDocument != null
                ? Icon(Icons.picture_as_pdf, size: 50, color: Colors.red)
                : null,
            onPreviewTap: _viewPDF,
          ),
        ],
      ),
    );
  }

  Widget _buildUploadTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Widget? preview,
    VoidCallback? onPreviewTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
        ),
        child: Row(
          children: [
            Icon(icon, color: Color(0xff6a11cb), size: 40),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(subtitle, style: TextStyle(fontSize: 14, color: Colors.grey)),
                ],
              ),
            ),
            if (preview != null)
              GestureDetector(
                onTap: onPreviewTap ?? onTap,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: SizedBox(width: 50, height: 50, child: preview),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// Full-Screen Image Viewer
class FullScreenImageScreen extends StatelessWidget {
  final File imageFile;
  FullScreenImageScreen({required this.imageFile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Center(child: Image.file(imageFile, fit: BoxFit.contain)),
    );
  }
}

// Full-Screen PDF Viewer
class FullScreenPDFScreen extends StatelessWidget {
  final File pdfFile;
  FullScreenPDFScreen({required this.pdfFile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Center(
        child: PdfView(
          controller: PdfController(document: PdfDocument.openFile(pdfFile.path)),
        ),
      ),
    );
  }
}

// Video Preview Widget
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
    return _controller.value.isInitialized
        ? AspectRatio(
      aspectRatio: _controller.value.aspectRatio,
      child: VideoPlayer(_controller),
    )
        : Center(child: CircularProgressIndicator());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
