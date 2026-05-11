import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:open_filex/open_filex.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../widgets/action_button.dart';
import '../../widgets/button_widget.dart';
import '../navigation_screen/navigation_screen.dart';
import '../season_screen_one/season_screen_one.dart';

class BookUploadData {
  final File? poster;
  final String title;
  final String description;
  final String? bookPath;

  BookUploadData({
    this.poster,
    required this.title,
    required this.description,
    this.bookPath,
  });

  BookUploadData copyWith({
    File? poster,
    String? title,
    String? description,
    String? bookPath,
  }) {
    return BookUploadData(
      poster: poster ?? this.poster,
      title: title ?? this.title,
      description: description ?? this.description,
      bookPath: bookPath ?? this.bookPath,
    );
  }
}

// --------------------------------------------------------------------------
// Helper Widget for custom action button
// --------------------------------------------------------------------------

/// A custom button widget used in the UI for a consistent look.


// --------------------------------------------------------------------------
// First Screen: UploadBookScreen
// --------------------------------------------------------------------------

/// The first screen for selecting a poster and entering title and description.


// --------------------------------------------------------------------------
// Second Screen: UploadBookScreenSecond
// --------------------------------------------------------------------------

/// The second screen for selecting the book file (PDF).


// --------------------------------------------------------------------------
// Third Screen: UploadBookScreenDetails with API Integration
// --------------------------------------------------------------------------

/// The third and final screen where all details are entered and the API call is made.
class UploadBookScreenDetails extends StatefulWidget {
  final BookUploadData data;
  const UploadBookScreenDetails({super.key, required this.data});

  @override
  _UploadBookScreenDetailsState createState() => _UploadBookScreenDetailsState();
}

class _UploadBookScreenDetailsState extends State<UploadBookScreenDetails> {
  final TextEditingController _castController = TextEditingController();
  final TextEditingController _writerController = TextEditingController();
  final TextEditingController _contentAdvisoryController = TextEditingController();
  final TextEditingController _tagsController = TextEditingController();
  final TextEditingController _languageController = TextEditingController();

  List<String> _genres = ['Fiction', 'Non-Fiction', 'Fantasy', 'Science Fiction', 'Romance' ,
  'Mystery' , 'Thriller' , 'Horror' , 'Historical' , 'Biography' , 'Poetry' , 'Adventure' , 'Children' ,
    'Young Adult'
  ];
  List<String> _selectedGenres = [];
  List<String> _languages = [];
  String _contentRating = '';

  bool _isLoading = false;
  String? _uploadMessage;

  // Error states for text fields
  String? _castError;
  String? _writerError;
  String? _contentAdvisoryError;
  String? _tagsError;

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
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isError ? Colors.red : Colors.green,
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
            child: const Text(
              'OK',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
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
            insetPadding: const EdgeInsets.all(20),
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
                      padding: const EdgeInsets.all(20),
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
                          const SizedBox(height: 5),
                          Text(
                            "Read carefully before using the app!",
                            style: TextStyle(color: Colors.black87),
                          ),
                        ],
                      ),
                    ),

                    // Terms Content
                    Container(
                      padding: const EdgeInsets.all(16),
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
                              ),
                              Expanded(
                                child: Text(
                                  "I have read and accept the terms & conditions.",
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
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
                                    padding: const EdgeInsets.symmetric(vertical: 14),
                                  ),
                                  child: Text(
                                    "Decline",
                                    style: TextStyle(color: Colors.black),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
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
                                    padding: const EdgeInsets.symmetric(vertical: 14),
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
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
            ),
            const SizedBox(height: 5),
            Text(
              desc,
              style: const TextStyle(color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }

  // Clear error when user starts typing
  void _clearError(TextEditingController controller, Function(String?) setError) {
    if (controller.text.isNotEmpty) {
      setError(null);
    }
  }

  // Validation method
  bool _validateForm() {
    bool isValid = true;

    // Clear previous errors
    setState(() {
      _castError = null;
      _writerError = null;
      _contentAdvisoryError = null;
      _tagsError = null;
    });

    // Validate text fields with red errors
    if (_castController.text.isEmpty) {
      setState(() => _castError = 'Cast information is required');
      isValid = false;
    }

    if (_writerController.text.isEmpty) {
      setState(() => _writerError = 'Writer name is required');
      isValid = false;
    }

    if (_contentAdvisoryController.text.isEmpty) {
      setState(() => _contentAdvisoryError = 'Content advisory is required');
      isValid = false;
    }

    if (_tagsController.text.isEmpty) {
      setState(() => _tagsError = 'Tags are required');
      isValid = false;
    }

    // Validate other fields with alert dialogs
    if (_selectedGenres.isEmpty) {
      _showBeautifulDialog(
        title: 'Missing Genre',
        message: 'Please select at least one genre for your book.',
        isError: true,
      );
      isValid = false;
    }

    if (_languages.isEmpty) {
      _showBeautifulDialog(
        title: 'Missing Languages',
        message: 'Please add at least one language for your book.',
        isError: true,
      );
      isValid = false;
    }

    if (_contentRating.isEmpty) {
      _showBeautifulDialog(
        title: 'Missing Content Rating',
        message: 'Please select a content rating for your book.',
        isError: true,
      );
      isValid = false;
    }

    return isValid;
  }

  // Handle upload with validation and terms dialog
  Future<void> _handleUpload() async {
    if (!_validateForm()) {
      return;
    }

    final bool agreed = await _showTermsDialog();
    if (agreed) {
      await _uploadBook();
    }
  }

  /// Function to make the API call to upload the book.
  Future<void> _uploadBook() async {
    setState(() {
      _isLoading = true;
      _uploadMessage = null;
    });

    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String? token = prefs.getString('token');

      if (token == null) {
        _showBeautifulDialog(
          title: 'Authentication Error',
          message: 'Authentication token not found. Please log in.',
          isError: true,
        );
        setState(() {
          _isLoading = false;
        });
        return;
      }

      final uri = Uri.parse("https://backend-vindie-stream.onrender.com/api/v1/books/upload-books");
      final request = http.MultipartRequest('POST', uri);

      // Set the authorization header
      request.headers['Authorization'] = 'Bearer $token';

      // Add text fields
      request.fields['title'] = widget.data.title;
      request.fields['description'] = widget.data.description;

      // Prepare the bookDetails array as a JSON string
      final Map<String, dynamic> bookDetailsMap = {
        "cast": _castController.text,
        "writerName": _writerController.text,
        "contentAdvisory": _contentAdvisoryController.text,
        "tags": _tagsController.text.split(',').map((tag) => tag.trim()).toList(),
        "genre": _selectedGenres,
        "languages": _languages,
        "contentRating": _contentRating,
      };

      // The API expects this as an array with one object, so we wrap it
      final bookDetailsArray = [bookDetailsMap];
      request.fields['bookDetails'] = jsonEncode(bookDetailsArray);

      // Add the file attachments
      if (widget.data.poster != null) {
        request.files.add(
          await http.MultipartFile.fromPath('poster', widget.data.poster!.path),
        );
      }
      if (widget.data.bookPath != null) {
        request.files.add(
          await http.MultipartFile.fromPath('book', widget.data.bookPath!),
        );
      }

      // Send the request
      final response = await request.send();

      // Read the response
      final responseBody = await response.stream.bytesToString();

      if (response.statusCode == 201) {
        _showBeautifulDialog(
          title: 'Upload Successful',
          message: 'Your book has been uploaded successfully!',
          isError: false,
          onConfirm: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const NavigationScreen()),
            );
          },
        );
        print('Upload Success: $responseBody');
      } else {
        final errorData = jsonDecode(responseBody);
        _showBeautifulDialog(
          title: 'Upload Failed',
          message: 'Upload failed. Status code: ${response.statusCode}. Error: ${errorData['message'] ?? responseBody}',
          isError: true,
        );
        print('Upload Failed: $responseBody');
      }
    } catch (e) {
      _showBeautifulDialog(
        title: 'Upload Error',
        message: 'An error occurred during upload: $e',
        isError: true,
      );
      print('Upload Error: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _castController.dispose();
    _writerController.dispose();
    _contentAdvisoryController.dispose();
    _tagsController.dispose();
    _languageController.dispose();
    super.dispose();
  }

  Widget _buildTextField(String label, TextEditingController controller, String? errorText) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: controller,
            onChanged: (value) => _clearError(controller, (error) {
              setState(() {
                switch (label) {
                  case 'Cast':
                    _castError = error;
                    break;
                  case 'Writer Name':
                    _writerError = error;
                    break;
                  case 'Content Advisory':
                    _contentAdvisoryError = error;
                    break;
                  case 'Tags':
                    _tagsError = error;
                    break;
                }
              });
            }),
            decoration: InputDecoration(
              labelText: '$label *',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              errorText: errorText,
              errorStyle: const TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGenreChips() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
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
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Languages *",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xff2C2D54),
            ),
          ),
          const SizedBox(height: 10),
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
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _languageController,
                  decoration:  InputDecoration(
                    labelText: 'Add Language *',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () {
                  final lang = _languageController.text.trim();
                  if (lang.isNotEmpty && !_languages.contains(lang)) {
                    setState(() {
                      _languages.add(lang);
                      _languageController.clear();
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
    final ratings = ['All Songs', '13+ (Teen)', '18+ (Adult)', 'R', 'NC-17'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 10.0, right: 20.0, bottom: 4),
            child: Text(
              "Content Rating *",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xff2C2D54),
              ),
            ),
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
          'Book Details',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 20.0, right: 20.0, bottom: 4),
                  child: Text(
                    "Cast *",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff2C2D54),
                    ),
                  ),
                ),
                _buildTextField('Cast', _castController, _castError),
                const Padding(
                  padding: EdgeInsets.only(left: 20.0, right: 20.0, bottom: 4),
                  child: Text(
                    "Writer Name *",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff2C2D54),
                    ),
                  ),
                ),
                _buildTextField('Writer Name', _writerController, _writerError),
                const Padding(
                  padding: EdgeInsets.only(left: 20.0, right: 20.0, bottom: 4),
                  child: Text(
                    "Content Advisory *",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff2C2D54),
                    ),
                  ),
                ),
                _buildTextField('Content Advisory', _contentAdvisoryController, _contentAdvisoryError),
                const Padding(
                  padding: EdgeInsets.only(left: 20.0, right: 20.0, bottom: 4),
                  child: Text(
                    "Tags *",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff2C2D54),
                    ),
                  ),
                ),
                _buildTextField('Tags', _tagsController, _tagsError),
                const SizedBox(height: 10),
                const Padding(
                  padding: EdgeInsets.only(left: 20.0, right: 20.0, bottom: 4),
                  child: Text(
                    "Select Genre *",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff2C2D54),
                    ),
                  ),
                ),
                _buildGenreChips(),
                const SizedBox(height: 10),
                _buildLanguageSection(),
                const SizedBox(height: 10),
                _buildContentRating(),
                const SizedBox(height: 10),
                Center(
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.9,
                    height: 61,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _handleUpload,
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.upload, color: Colors.white),
                          const SizedBox(width: 5),
                          Text(
                            "Upload Book",
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff7379BA),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}