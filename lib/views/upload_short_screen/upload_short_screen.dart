
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../navigation_screen/navigation_screen.dart';
import '../upload_movie_screen/upload_movie_screen.dart';


// class UploadShortsScreen extends StatefulWidget {
//   const UploadShortsScreen({super.key});
//
//   @override
//   State<UploadShortsScreen> createState() => _UploadShortsScreenState();
// }
//
// class _UploadShortsScreenState extends State<UploadShortsScreen> {
//   File? _selectedVideo;
//   final TextEditingController _descriptionController = TextEditingController();
//   Future<void> _pickVideo() async {
//     final pickedFile = await ImagePicker().pickVideo(
//       source: ImageSource.gallery,
//     );
//
//     if (pickedFile != null) {
//       setState(() {
//         _selectedVideo = File(pickedFile.path);
//       });
//     }
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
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
//                   // Navigator.push(context, MaterialPageRoute(builder: (context) => UploadMovieScreen()));
//                 }, child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Image.asset('assets/images/export.png' , width: 24, height: 24,),
//                     SizedBox(width: 8,),
//                     Text("Upload" , style: TextStyle(color: Colors.white),),
//                   ],
//                 ),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Color(0xff7379BA),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(14)
//                   )
//                 ),
//                 )),
//             SizedBox(height: 8,),
//           ],
//         ),
//       ),
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//
//         title: const Text('Upload Shorts' , style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'Select Video',
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               GestureDetector(
//                 onTap: _pickVideo,
//                 child: Container(
//                   height: 400,
//                   decoration: BoxDecoration(
//                     color: Color(0xffEBEBF5),
//                     borderRadius: BorderRadius.circular(12),
//                     border: Border.all(
//                       color: Colors.grey.shade400,
//                       width: 1,
//                     ),
//                   ),
//                   child: _selectedVideo == null
//                       ? Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(
//                           Icons.add,
//                           size: 48,
//                           color: Colors.grey.shade600,
//                         ),
//                         const SizedBox(height: 8),
//                         Text(
//                           'Tap to add video',
//                           style: TextStyle(
//                             color: Colors.grey.shade600,
//                             fontSize: 16,
//                           ),
//                         ),
//                       ],
//                     ),
//                   )
//                       : ClipRRect(
//                     borderRadius: BorderRadius.circular(12),
//                     child: Image.file(
//                       _selectedVideo!,
//                       fit: BoxFit.cover,
//                       width: double.infinity,
//                       height: double.infinity,
//                       errorBuilder: (context, error, stackTrace) => Center(
//                         child: Icon(
//                           Icons.videocam,
//                           size: 48,
//                           color: Colors.grey.shade600,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               const Text(
//                 'Description (optional)',
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Container(
//                 height: 112,
//                 child: TextField(
//                   controller: _descriptionController,
//                   decoration: InputDecoration(
//                     hintText: 'Describe your short in one or two lines...',
//                     hintStyle: TextStyle(color: Colors.grey.shade500),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                       borderSide: BorderSide(
//                         color: Colors.grey.shade400,
//                         width: 1,
//                       ),
//                     ),
//                     enabledBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                       borderSide: BorderSide(
//                         color: Colors.grey.shade400,
//                         width: 1,
//                       ),
//                     ),
//                     focusedBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                       borderSide: BorderSide(
//                         color: Colors.blue.shade400,
//                         width: 2,
//                       ),
//                     ),
//                     contentPadding: const EdgeInsets.symmetric(
//                       horizontal: 16,
//                       vertical: 12,
//                     ),
//                   ),
//                   maxLines: 2,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   void dispose() {
//     _descriptionController.dispose();
//     super.dispose();
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

class CreatorModel {
  String? sId;
  String? fullName;
  String? profileImg;

  CreatorModel({this.sId, this.fullName, this.profileImg});

  CreatorModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    fullName = json['fullName'];
    profileImg = json['profileImg'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['fullName'] = fullName;
    data['profileImg'] = profileImg;
    return data;
  }
}
class ShortsModelClass {
  bool? success;
  String? message;
  Data? data;

  ShortsModelClass({this.success, this.message, this.data});

  ShortsModelClass.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? description;
  String? videoUrl;
  CreatorModel? creator;

  String? sId;
  List<dynamic>? views;
  List<dynamic>? likes;
  List<dynamic>? dislikes;
  List<dynamic>? shares;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Data({
    this.description,
    this.videoUrl,
    this.creator,
    this.sId,
    this.views,
    this.likes,
    this.dislikes,
    this.shares,
    this.createdAt,
    this.updatedAt,
    this.iV,
  });

  Data.fromJson(Map<String, dynamic> json) {
    description = json['description'];

    videoUrl = json['videoUrl'];
    // creator = json['creator'];
    creator = json['creator'] != null ? CreatorModel.fromJson(json['creator']) : null;

    sId = json['_id'];
    if (json['views'] != null) {
      views = List<dynamic>.from(json['views']);
    }
    if (json['likes'] != null) {
      likes = List<dynamic>.from(json['likes']);
    }
    if (json['dislikes'] != null) {
      dislikes = List<dynamic>.from(json['dislikes']);
    }
    if (json['shares'] != null) {
      shares = List<dynamic>.from(json['shares']);
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['description'] = description;
    data['videoUrl'] = videoUrl;
    // data['creator'] = creator;
    if (creator != null) {
      data['creator'] = creator!.toJson();
    }
    data['_id'] = sId;
    if (views != null) {
      data['views'] = views;
    }
    if (likes != null) {
      data['likes'] = likes;
    }
    if (dislikes != null) {
      data['dislikes'] = dislikes;
    }
    if (shares != null) {
      data['shares'] = shares;
    }
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}

class UploadShortsScreen extends StatefulWidget {
  const UploadShortsScreen({super.key});

  @override
  State<UploadShortsScreen> createState() => _UploadShortsScreenState();
}

class _UploadShortsScreenState extends State<UploadShortsScreen> {
  File? _selectedVideo;
  final TextEditingController _descriptionController = TextEditingController();
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;
  bool _isLoading = false;
  String _message = '';

  @override
  void initState() {
    super.initState();
  }

  // Future<void> _pickVideo() async {
  //   final pickedFile = await ImagePicker().pickVideo(
  //     source: ImageSource.gallery,
  //   );

  //   if (pickedFile != null) {
  //     setState(() {
  //       _selectedVideo = File(pickedFile.path);
  //       _initializeVideoPlayer();
  //     });
  //   }
  // }
  Future<void> _pickVideo() async {
  final pickedFile = await ImagePicker().pickVideo(source: ImageSource.gallery);

  if (pickedFile != null) {
    // Dispose old controllers before assigning new file
    _chewieController?.dispose();
    _videoPlayerController?.dispose();

    setState(() {
      _selectedVideo = File(pickedFile.path);
    });

    _initializeVideoPlayer();
  }
}

void _showErrorDialog(String message) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        elevation: 10,
        title: const Text(
          "Error",
          style: TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          message,
          style: const TextStyle(fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              "OK",
              style: TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      );
    },
  );
}





  void _initializeVideoPlayer() {
    if (_selectedVideo != null) {
      _videoPlayerController = VideoPlayerController.file(_selectedVideo!)
        ..initialize().then((_) {
          _chewieController = ChewieController(
            videoPlayerController: _videoPlayerController!,
            autoPlay: true,
            looping: false,
          );
          setState(() {});
        }).catchError((error) {
          _chewieController?.dispose();
          _videoPlayerController?.dispose();
          _videoPlayerController = null;
          _chewieController = null;
          setState(() {
            _message = 'Failed to load video: $error';
          });
        });
    }
  }
Future<void> _uploadVideo() async {
  // VALIDATION: Check video
  if (_selectedVideo == null) {
    _showErrorDialog("Please select a video before uploading.");
    return;
  }

  // VALIDATION: Check description
  if (_descriptionController.text.trim().isEmpty) {
    _showErrorDialog("Please enter a description before uploading.");
    return;
  }

  setState(() {
    _isLoading = true;
    _message = '';
  });

  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final String? token = prefs.getString('token');

  if (token == null) {
    _showErrorDialog("Authentication token not found. Please log in again.");
    setState(() => _isLoading = false);
    return;
  }

  try {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse('https://backend-vindie-stream.onrender.com/api/v1/users/upload-shorts'),
    );

    // Add Authorization
    request.headers.addAll({'Authorization': 'Bearer $token'});

    // Add Description
    request.fields['description'] = _descriptionController.text.trim();

    // Add Video
    request.files.add(await http.MultipartFile.fromPath('video', _selectedVideo!.path));

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 201) {
      final ShortsModelClass shortsModel =
          ShortsModelClass.fromJson(jsonDecode(response.body));

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text("Success", style: TextStyle(fontWeight: FontWeight.bold)),
          content: const Text("Short has been uploaded Successfully"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const NavigationScreen()),
                );
              },
              child: const Text(
                "Next",
                style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      );

      // Reset
      _descriptionController.clear();
      _chewieController?.dispose();
      _videoPlayerController?.dispose();

      setState(() {
        _selectedVideo = null;
        _chewieController = null;
        _videoPlayerController = null;
      });
    } else {
      final Map<String, dynamic> responseBody = jsonDecode(response.body);
      _showErrorDialog(
        "Upload failed. Error: ${responseBody['message'] ?? 'Unknown error'}",
      );
    }
  } catch (e) {
    _showErrorDialog("An error occurred: $e");
  } finally {
    setState(() => _isLoading = false);
  }
}

  // Future<void> _uploadVideo() async {
  //   if (_selectedVideo == null) {
  //     setState(() {
  //       _message = 'Please select a video first.';
  //     });
  //     return;
  //   }

  //   setState(() {
  //     _isLoading = true;
  //     _message = '';
  //   });

  //   final SharedPreferences prefs = await SharedPreferences.getInstance();
  //   final String? token = prefs.getString('token');

  //   if (token == null) {
  //     setState(() {
  //       _message = 'Authentication token not found. Please log in again.';
  //       _isLoading = false;
  //     });
  //     return;
  //   }

  //   try {
  //     var request = http.MultipartRequest(
  //       'POST',
  //       Uri.parse('https://backend-vindie-stream.onrender.com/api/v1/users/upload-shorts'),
  //     );

  //     // Add the authorization header
  //     request.headers.addAll({
  //       'Authorization': 'Bearer $token',
  //     });

  //     // Add the description field
  //     request.fields['description'] = _descriptionController.text;

  //     // Add the video file
  //     request.files.add(
  //       await http.MultipartFile.fromPath(
  //         'video',
  //         _selectedVideo!.path,
  //       ),
  //     );

  //     final http.StreamedResponse streamedResponse = await request.send();
  //     final response = await http.Response.fromStream(streamedResponse);

  //     if (response.statusCode == 201) {
  //       final ShortsModelClass shortsModel = ShortsModelClass.fromJson(jsonDecode(response.body));
  //       setState(() {
  //         _message = shortsModel.message ?? 'Upload successful!';
  //       });
  //       showDialog(
  //         context: context,
  //         builder: (BuildContext context) {
  //           return AlertDialog(
  //             backgroundColor: Colors.white,
  //             shape: RoundedRectangleBorder(
  //               borderRadius: BorderRadius.circular(16.0),
  //             ),
  //             title: const Text(
  //               'Success',
  //               style: TextStyle(fontWeight: FontWeight.bold),
  //             ),
  //             content: const Text(
  //               'Short has been uploaded Successfully',
  //               style: TextStyle(fontSize: 16),
  //             ),
  //             actions: [
  //               TextButton(
  //                 onPressed: () {
  //                   Navigator.of(context).pop(); // Dismiss the dialog
  //                   Navigator.pushReplacement(
  //                     context,
  //                     MaterialPageRoute(builder: (context) => const NavigationScreen()),
  //                   );
  //                 },
  //                 child: const Text(
  //                   'Next',
  //                   style: TextStyle(
  //                     color: Colors.blue,
  //                     fontWeight: FontWeight.bold,
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           );
  //         },
  //       );

  //       // Clear fields on success
  //       _descriptionController.clear();
  //       setState(() {
  //         _selectedVideo = null;
  //         _chewieController?.dispose();
  //         _videoPlayerController?.dispose();
  //         _chewieController = null;
  //         _videoPlayerController = null;
  //       });

  //     } else {
  //       final Map<String, dynamic> responseBody = jsonDecode(response.body);
  //       setState(() {
  //         _message = 'Upload failed. Status code: ${response.statusCode}. Error: ${responseBody['message']}';
  //       });
  //     }
  //   } catch (e) {
  //     setState(() {
  //       _message = 'An error occurred: $e';
  //     });
  //   } finally {
  //     setState(() {
  //       _isLoading = false;
  //     });
  //   }
  // }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: Container(
        color: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
                width: MediaQuery.of(context).size.width * 0.9,
                height: 61,
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : ElevatedButton(
                  onPressed: _uploadVideo,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/images/export.png' , width: 24, height: 24,),
                      SizedBox(width: 8,),
                      Text("Upload" , style: TextStyle(color: Colors.white),),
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
            if (_message.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Text(
                  _message,
                  style: TextStyle(
                    color: _message.contains('successful') ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Upload Shorts', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Select Video',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              // GestureDetector(
              //   onTap: _pickVideo,
              //   child: Container(
              //     height: 400,
              //     decoration: BoxDecoration(
              //       color: Color(0xffEBEBF5),
              //       borderRadius: BorderRadius.circular(12),
              //       border: Border.all(
              //         color: Colors.grey.shade400,
              //         width: 1,
              //       ),
              //     ),
              //     child: _selectedVideo == null
              //         ? Center(
              //       child: Column(
              //         mainAxisAlignment: MainAxisAlignment.center,
              //         children: [
              //           Icon(
              //             Icons.add,
              //             size: 48,
              //             color: Colors.grey.shade600,
              //           ),
              //           const SizedBox(height: 8),
              //           Text(
              //             'Tap to add video',
              //             style: TextStyle(
              //               color: Colors.grey.shade600,
              //               fontSize: 16,
              //             ),
              //           ),
              //         ],
              //       ),
              //     )
              //         : (_chewieController != null && _chewieController!.videoPlayerController.value.isInitialized)
              //         ? ClipRRect(
              //       borderRadius: BorderRadius.circular(12),
              //       child: Chewie(
              //         controller: _chewieController!,
              //       ),
              //     )
              //         : Center(
              //       child: CircularProgressIndicator(),
              //     ),
              //   ),
              // ),
             
             GestureDetector(
  onTap: _pickVideo,
  child: Container(
    height: 400,
    decoration: BoxDecoration(
      color: const Color(0xffEBEBF5),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade400, width: 1),
    ),
    child: _selectedVideo == null
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.add, size: 48, color: Colors.grey.shade600),
                const SizedBox(height: 8),
                Text(
                  'Tap to add video',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
                ),
              ],
            ),
          )
        : (_chewieController != null &&
                _chewieController!.videoPlayerController.value.isInitialized)
            ? ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Chewie(controller: _chewieController!),
              )
            : const Center(child: CircularProgressIndicator()),
  ),
),
             
              const SizedBox(height: 16),
              const Text(
                'Description',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                height: 112,
                child: TextField(
                  controller: _descriptionController,
                  decoration: InputDecoration(
                    hintText: 'Describe your short in one or two lines...',
                    hintStyle: TextStyle(color: Colors.grey.shade500),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                        width: 1,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.blue.shade400,
                        width: 2,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                  maxLines: 2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _videoPlayerController?.dispose();
    _chewieController?.dispose();
    super.dispose();
  }
}
