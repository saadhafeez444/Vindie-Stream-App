import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../navigation_screen/navigation_screen.dart';
import '../upload_video_screen_second/upload_video_screen_second.dart';


import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import 'package:file_picker/file_picker.dart';

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import 'package:file_picker/file_picker.dart';

class MoviesModel {
  bool? success;
  String? message;
  Data? data;

  MoviesModel({this.success, this.message, this.data});

  MoviesModel.fromJson(Map<String, dynamic> json) {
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
  String? title;
  String? description;
  String? moviePoster;
  List<MovieDetails>? movieDetails;
  String? creator;
  String? videoUrl;
  String? trailerUrl;
  String? sId;
  List<dynamic>? views;
  List<dynamic>? likes;
  List<dynamic>? dislikes;
  List<dynamic>? shares;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Data(
      {this.title,
        this.description,
        this.moviePoster,
        this.movieDetails,
        this.creator,
        this.videoUrl,
        this.trailerUrl,
        this.sId,
        this.views,
        this.likes,
        this.dislikes,
        this.shares,
        this.createdAt,
        this.updatedAt,
        this.iV});

  Data.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    description = json['description'];
    moviePoster = json['moviePoster'];
    if (json['movieDetails'] != null) {
      movieDetails = <MovieDetails>[];
      json['movieDetails'].forEach((v) {
        movieDetails!.add(MovieDetails.fromJson(v));
      });
    }
    creator = json['creator'];
    videoUrl = json['videoUrl'];
    trailerUrl = json['trailerUrl'];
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
    data['title'] = title;
    data['description'] = description;
    data['moviePoster'] = moviePoster;
    if (movieDetails != null) {
      data['movieDetails'] = movieDetails!.map((v) => v.toJson()).toList();
    }
    data['creator'] = creator;
    data['videoUrl'] = videoUrl;
    data['trailerUrl'] = trailerUrl;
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

class MovieDetails {
  String? cast;
  String? directorName;
  String? writerName;
  String? contentAdvisory;
  List<String>? tags;
  List<String>? genre;
  List<String>? languages;
  String? contentRating;
  // NEW: Added properties for the new features


  MovieDetails(
      {this.cast,
        this.directorName,
        this.writerName,
        this.contentAdvisory,
        this.tags,
        this.genre,
        this.languages,
        this.contentRating,
      });

  MovieDetails.fromJson(Map<String, dynamic> json) {
    cast = json['cast'];
    directorName = json['directorName'];
    writerName = json['writerName'];
    contentAdvisory = json['contentAdvisory'];
    tags = json['tags'].cast<String>();
    genre = json['genre'].cast<String>();
    languages = json['languages'].cast<String>();
    contentRating = json['contentRating'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['cast'] = cast;
    data['directorName'] = directorName;
    data['writerName'] = writerName;
    data['contentAdvisory'] = contentAdvisory;
    data['tags'] = tags;
    data['genre'] = genre;
    data['languages'] = languages;
    data['contentRating'] = contentRating;
    return data;
  }
}



class MultiStepMovieUploadScreen extends StatefulWidget {
  const MultiStepMovieUploadScreen({super.key});

  @override
  State<MultiStepMovieUploadScreen> createState() => _MultiStepMovieUploadScreenState();
}

class _MultiStepMovieUploadScreenState extends State<MultiStepMovieUploadScreen> {
  // State for all steps
  int _currentStep = 0;
  bool _isAgeRestricted = false;
  bool _requiresDonation = false;
  bool _hideComments = false;

  // Step 1: Basic Details
  File? _selectedPoster;
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  // Step 2: Media Files
  File? _selectedMovieVideo;
  File? _selectedTrailer;
  File? _selectedAudio;
  File? _selectedSubtitle;
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;
  // NEW: Added properties for the new features
  bool requiresDonation = false;
  bool isAgeRestricted = false;
  bool hideComments = false;

  // Step 3: Metadata
  final TextEditingController _castController = TextEditingController();
  final TextEditingController _directorController = TextEditingController();
  final TextEditingController _writerController = TextEditingController();
  final TextEditingController _contentAdvisoryController = TextEditingController();
  final TextEditingController _tagsController = TextEditingController();
  final TextEditingController _languageInputController = TextEditingController();
  List<String> _genres = ['Action',
    'Comedy', 'Drama', 'Horror' , 'Romantic' , 'LGBTQ' , 'Religious', 'Documentary','Foreign',
  'Kids & Family' , 'Thriller' , 'Science Fiction' , 'Historical' , 'Fantasy'];
  List<String> _selectedGenres = [];
  List<String> _languages = [];
  String _contentRating = '';

  bool _isLoading = false;
  String _message = '';

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _castController.dispose();
    _directorController.dispose();
    _writerController.dispose();
    _contentAdvisoryController.dispose();
    _tagsController.dispose();
    _languageInputController.dispose();
    _videoPlayerController?.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  // Beautiful Alert Dialog for showing messages
  Future<void> _showBeautifulDialog({
    required String title,
    required String message,
    required bool isError,
    VoidCallback? onConfirm,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            Icon(
              isError ? Icons.error_outline : Icons.check_circle,
              color: isError ? Colors.red : Colors.green,
              size: 24,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                
                title,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: isError ? Colors.red : Colors.green,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          message,
          style: const TextStyle(fontSize: 16, color: Colors.black87),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              onConfirm?.call();
            },
            style: TextButton.styleFrom(
              backgroundColor: isError ? Colors.red : Colors.green,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              'OK',
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  // Validation functions for each step
  bool _validateStep1() {
    if (_selectedPoster == null) {
      _showBeautifulDialog(
        title: 'Missing Poster',
        message: 'Please select a poster image for your movie.',
        isError: true,
      );
      return false;
    }

    if (_titleController.text.isEmpty) {
      _showBeautifulDialog(
        title: 'Missing Title',
        message: 'Please enter a title for your movie.',
        isError: true,
      );
      return false;
    }

    if (_descriptionController.text.isEmpty) {
      _showBeautifulDialog(
        title: 'Missing Description',
        message: 'Please enter a description for your movie.',
        isError: true,
      );
      return false;
    }

    return true;
  }

  bool _validateStep2() {
    if (_selectedMovieVideo == null) {
      _showBeautifulDialog(
        title: 'Missing Movie Video',
        message: 'Please select the main movie video file.',
        isError: true,
      );
      return false;
    }

    if (_selectedTrailer == null) {
      _showBeautifulDialog(
        title: 'Missing Trailer',
        message: 'Please select a trailer video for your movie.',
        isError: true,
      );
      return false;
    }

    return true;
  }

  bool _validateStep3() {
    if (_castController.text.isEmpty) {
      _showBeautifulDialog(
        title: 'Missing Cast Information',
        message: 'Please enter the cast members for your movie.',
        isError: true,
      );
      return false;
    }

    if (_directorController.text.isEmpty) {
      _showBeautifulDialog(
        title: 'Missing Director Name',
        message: 'Please enter the director\'s name.',
        isError: true,
      );
      return false;
    }

    if (_writerController.text.isEmpty) {
      _showBeautifulDialog(
        title: 'Missing Writer Name',
        message: 'Please enter the writer\'s name.',
        isError: true,
      );
      return false;
    }

    if (_contentAdvisoryController.text.isEmpty) {
      _showBeautifulDialog(
        title: 'Missing Content Advisory',
        message: 'Please enter content advisory information.',
        isError: true,
      );
      return false;
    }

    if (_tagsController.text.isEmpty) {
      _showBeautifulDialog(
        title: 'Missing Tags',
        message: 'Please add some tags for your movie.',
        isError: true,
      );
      return false;
    }

    if (_selectedGenres.isEmpty) {
      _showBeautifulDialog(
        title: 'Missing Genre',
        message: 'Please select at least one genre for your movie.',
        isError: true,
      );
      return false;
    }

    if (_languages.isEmpty) {
      _showBeautifulDialog(
        title: 'Missing Languages',
        message: 'Please add at least one language for your movie.',
        isError: true,
      );
      return false;
    }

    if (_contentRating.isEmpty) {
      _showBeautifulDialog(
        title: 'Missing Content Rating',
        message: 'Please select a content rating for your movie.',
        isError: true,
      );
      return false;
    }

    return true;
  }

  void _nextStep() {
    bool isValid = true;
    
    switch (_currentStep) {
      case 0:
        isValid = _validateStep1();
        break;
      case 1:
        isValid = _validateStep2();
        break;
      case 2:
        isValid = _validateStep3();
        break;
    }

    if (isValid) {
      setState(() {
        _message = '';
        _currentStep++;
      });
    }
  }

  void _previousStep() {
    setState(() {
      _currentStep--;
    });
  }

  Future<void> _pickFile(String type) async {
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
            _selectedMovieVideo = File(path);
            break;
          case 'audio':
            _selectedAudio = File(path);
            break;
          case 'trailer':
            _selectedTrailer = File(path);
            _initializeTrailerPlayer();
            break;
          case 'subtitle':
            _selectedSubtitle = File(path);
            break;
        }
      });
      
      // Show success message
      _showBeautifulDialog(
        title: 'File Selected',
        message: '${type.capitalize()} file has been selected successfully!',
        isError: false,
      );
    }
  }

  Future<void> _pickPoster() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      setState(() {
        _selectedPoster = File(pickedFile.path);
      });
      
      // Show success message
      _showBeautifulDialog(
        title: 'Poster Selected',
        message: 'Poster image has been selected successfully!',
        isError: false,
      );
    }
  }

  void _initializeTrailerPlayer() {
    if (_selectedTrailer != null) {
      _videoPlayerController?.dispose();
      _chewieController?.dispose();

      _videoPlayerController = VideoPlayerController.file(_selectedTrailer!)
        ..initialize().then((_) {
          _chewieController = ChewieController(
            videoPlayerController: _videoPlayerController!,
            autoPlay: false,
            looping: false,
          );
          setState(() {});
        }).catchError((error) {
          _chewieController = null;
          _videoPlayerController = null;
          _showBeautifulDialog(
            title: 'Video Error',
            message: 'Failed to load video: $error',
            isError: true,
          );
        });
    }
  }

  Future<bool> _showTermsDialog() async {
    bool isAgreed = false;

    return await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: Colors.white,
              insetPadding: EdgeInsets.all(20),
              contentPadding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              content: SingleChildScrollView(
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Header Section
                      Container(
                        padding: EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Text(
                              "📜 Terms & Conditions",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              "Read carefully before using the app!",
                              style: TextStyle(color: Colors.black87),
                            ),
                          ],
                        ),
                      ),

                      // Terms Content
                      Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            _buildTermTile("1. 📌 Overview", "Vindie Stream is a platform for creative storytelling."),
                            _buildTermTile("2. ❌ Prohibited Content", "Includes illegal, harmful, or misleading content."),
                            _buildTermTile("3. 🚫 Violations", "Actions taken for violations include warnings and bans."),
                            _buildTermTile("4. 📩 Reporting", "Users can report content that breaks the rules."),
                            _buildTermTile("5. ⚖️ Ownership", "Creators retain ownership but grant licensing."),
                          ],
                        ),
                      ),

                      // Checkbox & Buttons
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Checkbox(
                                  value: isAgreed,
                                  onChanged: (value) {
                                    setState(() {
                                      isAgreed = value!;
                                    });
                                  },
                                  activeColor: Colors.green,
                                  checkColor: Colors.white,
                                  fillColor: MaterialStateProperty.resolveWith((states) {
                                    if (states.contains(MaterialState.selected)) {
                                      return Colors.green;
                                    }
                                    return Colors.white;
                                  }),
                                ),
                                Expanded(
                                  child: Text(
                                    "I have read and accept the terms & conditions.",
                                    style: TextStyle(color: Colors.black),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: TextButton(
                                    onPressed: () {
                                      Navigator.pop(context, false);
                                    },
                                    style: TextButton.styleFrom(
                                      backgroundColor: Colors.grey[300],
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      padding: EdgeInsets.symmetric(vertical: 14),
                                    ),
                                    child: Text(
                                      "Decline",
                                      style: TextStyle(color: Colors.black),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: TextButton(
                                    onPressed: isAgreed
                                        ? () {
                                      Navigator.pop(context, true);
                                    }
                                        : null,
                                    style: TextButton.styleFrom(
                                      backgroundColor: isAgreed ? Colors.green : Colors.grey,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      padding: EdgeInsets.symmetric(vertical: 14),
                                    ),
                                    child: Text(
                                      "Accept",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    ) ?? false;
  }

  Widget _buildTermTile(String title, String desc) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
            ),
            SizedBox(height: 5),
            Text(
              desc,
              style: TextStyle(color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }

  // The new function that handles the button press logic
  Future<void> _handleButtonPress() async {
    if (_currentStep == 2) {
      // This is the final step, show the dialog before uploading
      final bool agreed = await _showTermsDialog();
      if (agreed) {
        await _uploadMovie();
      }
    } else {
      // This is a normal "Continue" button press
      _nextStep();
    }
  }

  Future<void> _uploadMovie() async {
    // This function will handle the combined upload of all data in one request.

    setState(() {
      _isLoading = true;
      _message = '';
    });

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    if (token == null) {
      _showBeautifulDialog(
        title: 'Authentication Error',
        message: 'Authentication token not found. Please log in again.',
        isError: true,
      );
      setState(() {
        _isLoading = false;
      });
      return;
    }

    // Final validation before upload
    if (!_validateStep1() || !_validateStep2() || !_validateStep3()) {
      setState(() {
        _isLoading = false;
      });
      return;
    }

    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('https://backend-vindie-stream.onrender.com/api/v1/users/upload-movies'),
      );

      request.headers.addAll({
        'Authorization': 'Bearer $token',
      });

      // Add text fields
      request.fields['title'] = _titleController.text;
      request.fields['description'] = _descriptionController.text;

      // Add movieDetails as a JSON string
      final movieDetails = MovieDetails(
        cast: _castController.text,
        directorName: _directorController.text,
        writerName: _writerController.text,
        contentAdvisory: _contentAdvisoryController.text,
        tags: _tagsController.text.split(',').map((e) => e.trim()).toList(),
        genre: _selectedGenres,
        languages: _languages,
        contentRating: _contentRating,
      );
      // The API seems to expect the movieDetails as a single-element JSON array
      request.fields['movieDetails'] = jsonEncode([movieDetails.toJson()]);

      // Add the file parts with the correct field names from your Postman request
      if (_selectedPoster != null) {
        request.files.add(await http.MultipartFile.fromPath(
          'poster', // Using 'poster' to match Postman
          _selectedPoster!.path,
        ));
      }

      if (_selectedMovieVideo != null) {
        request.files.add(await http.MultipartFile.fromPath(
          'video', // Using 'video' to match Postman
          _selectedMovieVideo!.path,
        ));
      }

      // Add optional files if they are selected
      if (_selectedTrailer != null) {
        request.files.add(await http.MultipartFile.fromPath(
          'trailer', // Assuming 'trailer' is the field name for the trailer file
          _selectedTrailer!.path,
        ));
      }

      final http.StreamedResponse streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      print('Upload Response Status Code: ${response.statusCode}');
      print('Upload Response Body: ${response.body}');

      if (response.statusCode == 201) {
        final MoviesModel moviesModel = MoviesModel.fromJson(jsonDecode(response.body));
        
        // Show success dialog
        await _showBeautifulDialog(
          title: 'Upload Successful',
          message: moviesModel.message ?? 'Movie uploaded successfully!',
          isError: false,
          onConfirm: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const NavigationScreen()),
            );
          },
        );
        
        _resetForm();
      } else {
        try {
          final Map<String, dynamic> responseBody = jsonDecode(response.body);
          _showBeautifulDialog(
            title: 'Upload Failed',
            message: 'Status code: ${response.statusCode}. Error: ${responseBody['message']}',
            isError: true,
          );
        } catch (e) {
          _showBeautifulDialog(
            title: 'Upload Failed',
            message: 'Status code: ${response.statusCode}. Unexpected server response.',
            isError: true,
          );
        }
      }
    } catch (e) {
      _showBeautifulDialog(
        title: 'Upload Error',
        message: 'An error occurred during the upload: $e',
        isError: true,
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _resetForm() {
    _currentStep = 0;
    _selectedPoster = null;
    _selectedMovieVideo = null;
    _selectedTrailer = null;
    _selectedAudio = null;
    _selectedSubtitle = null;
    _titleController.clear();
    _descriptionController.clear();
    _castController.clear();
    _directorController.clear();
    _writerController.clear();
    _contentAdvisoryController.clear();
    _tagsController.clear();
    _languageInputController.clear();
    setState(() {
      _selectedGenres.clear();
      _languages.clear();
      _contentRating = '';
    });
    _videoPlayerController?.dispose();
    _chewieController?.dispose();
  }

  Widget _buildStep1() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Center(
              child: GestureDetector(
                onTap: _pickPoster,
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.4,
                  height: 200,
                  decoration: BoxDecoration(
                    color: const Color(0xffEBEBF5),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.grey.shade400,
                      width: 1,
                    ),
                  ),
                  child: _selectedPoster == null
                      ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.add,
                          size: 48,
                          color: Colors.grey.shade600,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Add a Poster',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  )
                      : ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(
                      _selectedPoster!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Title *',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                hintText: 'Add Title',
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
                  vertical: 6,
                ),
              ),
              maxLines: 1,
            ),
            const SizedBox(height: 16),
            const Text(
              'Description *',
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
                  hintText: 'Add Short description',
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
    );
  }

  Widget _buildStep2() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildMediaRow(
            title: 'Upload Movie Video *',
            type: 'video',
            file: _selectedMovieVideo,
          ),
          _buildMediaRow(
            title: 'Upload Trailer *',
            type: 'trailer',
            file: _selectedTrailer,
          ),
    
          if (_selectedTrailer != null && _chewieController != null && _chewieController!.videoPlayerController.value.isInitialized)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: AspectRatio(
                aspectRatio: _videoPlayerController!.value.aspectRatio,
                child: Chewie(
                  controller: _chewieController!,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStep3() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 4),
            child: Text("Cast *" , style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,
                color: Color(0xff2C2D54)),),
          ),
          _buildTextField('Cast', _castController),
          Padding(
            padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 4),
            child: Text("Director Name *" , style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,
                color: Color(0xff2C2D54)),),
          ),
          _buildTextField('Director Name', _directorController),
          Padding(
            padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 4),
            child: Text("Writer Name *" , style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,
                color: Color(0xff2C2D54)),),
          ),
          _buildTextField('Writer Name', _writerController),
          Padding(
            padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 4),
            child: Text("Content Advisory *" , style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,
                color: Color(0xff2C2D54)),),
          ),
          _buildTextField('Content Advisory', _contentAdvisoryController),
          Padding(
            padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 4),
            child: Text("Tags *" , style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,
                color: Color(0xff2C2D54)),),
          ),
          _buildTextField('Tags', _tagsController),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 4),
            child: Text("Select Genre *" , style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,
                color: Color(0xff2C2D54)),),
          ),
          _buildGenreChips(),
          SizedBox(height: 10),
          _buildLanguageSection(),
          SizedBox(height: 10),
          _buildContentRating(),
          SizedBox(height: 10),

          SwitchListTile(
            title: const Text('Age Restricted (18+)', style: TextStyle(fontSize: 16)),
            value: _isAgeRestricted,
            onChanged: (bool value) {
              setState(() {
                _isAgeRestricted = value;
              });
            },
            activeColor: Color(0xff7379BA),
          ),

          SwitchListTile(
            title: const Text('Require Donation to Unlock', style: TextStyle(fontSize: 16)),
            value: _requiresDonation,
            onChanged: (bool value) {
              setState(() {
                _requiresDonation = value;
              });
            },
            activeColor: Color(0xff7379BA),
          ),

          SwitchListTile(
            title: const Text('Hide Comments Section', style: TextStyle(fontSize: 16)),
            value: _hideComments,
            onChanged: (bool value) {
              setState(() {
                _hideComments = value;
              });
            },
            activeColor: Color(0xff7379BA),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildMediaRow({
    required String title,
    required String type,
    required File? file,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        Row(
          children: [
            GestureDetector(
              onTap: () => _pickFile(type),
              child: Container(
                width: MediaQuery.of(context).size.width * 0.35,
                height: 100,
                margin: const EdgeInsets.only(left: 20, right: 10, bottom: 10),
                decoration: BoxDecoration(
                  color: const Color(0xffEBEBF5),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      file != null ? Icons.check_circle : Icons.add_circle,
                      size: 40,
                      color: file != null ? Colors.green : Colors.grey,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      file == null
                          ? 'Add ${type[0].toUpperCase()}${type.substring(1)}'
                          : 'Selected',
                      style: const TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              height: 100,
              width: MediaQuery.of(context).size.width * 0.35,
              margin: const EdgeInsets.only(right: 20, bottom: 10),
              decoration: BoxDecoration(
                color: file == null ? Colors.grey[200] : Colors.green[100],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey),
              ),
              child: IconButton(
                icon: const Icon(Icons.add),
                onPressed: () => _pickFile(type),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  Widget _buildGenreChips() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.black, width: 1),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: _selectedGenres.isNotEmpty ? _selectedGenres.first : null,
            hint: const Text(
              "Select Genre *",
              style: TextStyle(color: Colors.black),
            ),
            icon: const Icon(Icons.arrow_drop_down, color: Colors.black),
            isExpanded: true,
            items: _genres.map((genre) {
              return DropdownMenuItem<String>(
                value: genre,
                child: Text(
                  genre,
                  style: const TextStyle(color: Colors.black),
                ),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                _selectedGenres
                  ..clear()
                  ..add(value!);
              });
            },
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Languages *" , style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,
              color: Color(0xff2C2D54)),),
          SizedBox(height: 10,),
          Wrap(
            spacing: 10,
            children: _languages
                .map((lang) => Chip(
              label: Text(lang),
              onDeleted: () {
                setState(() {
                  _languages.remove(lang);
                });
              },
            ))
                .toList(),
          ),
          SizedBox(height: 10,),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _languageInputController,
                  decoration: InputDecoration(
                    labelText: 'Add Language *',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              IconButton(
                icon: Icon(Icons.add),
                onPressed: () {
                  final lang = _languageInputController.text.trim();
                  if (lang.isNotEmpty && !_languages.contains(lang)) {
                    setState(() {
                      _languages.add(lang);
                      _languageInputController.clear();
                    });
                  } else if (lang.isEmpty) {
                    _showBeautifulDialog(
                      title: 'Empty Language',
                      message: 'Please enter a language name.',
                      isError: true,
                    );
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContentRating() {
    final ratings = ['All Songs', '13+ (Teen)', '18+ (Adult)', 'R', 'NC-17',
      'V-Y', 'TV-Y7' , 'TV-G', 'TV-PG' , 'TV-14' , 'TV-MA C' , 'C8', 'G'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 10.0, right: 20.0, bottom: 4),
            child: Text("Content Rating *" , style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,
                color: Color(0xff2C2D54)),),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ratings.map((rating) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Radio<String>(
                      value: rating,
                      groupValue: _contentRating,
                      onChanged: (value) {
                        setState(() {
                          _contentRating = value!;
                        });
                      },
                    ),
                    Text(rating),
                    const SizedBox(width: 10),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          _currentStep == 0
              ? 'Upload Movie'
              : _currentStep == 1
              ? 'Upload Media'
              : 'Movie Details',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: IndexedStack(
        index: _currentStep,
        children: [
          _buildStep1(),
          _buildStep2(),
          _buildStep3(),
        ],
      ),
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
                onPressed: _currentStep < 2 ? _nextStep : _handleButtonPress,
                child: Text(
                  _currentStep < 2 ? "Continue" : "Upload Movie",
                  style: const TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff7379BA),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            if (_message.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Text(
                  _message,
                  style: TextStyle(
                    color: _message.contains('successfully') ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// Extension for string capitalization
extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${this.substring(1)}";
  }
}

