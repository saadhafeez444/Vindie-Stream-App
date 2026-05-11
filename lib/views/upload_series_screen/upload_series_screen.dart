
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'dart:io';


import 'package:vindie_stream/views/navigation_screen/navigation_screen.dart';

// class EpisodeData {
//   String? episodePosterPath;
//   String? episodeVideoPath;
//   String? directorName;
//   String? writerName;
//   String? contentAdvisory;
//   String? contentRating;
//   List<String> cast = [];
//   List<String> tags = [];
//   List<String> genre = [];
//   List<String> languages = [];
// }
//
// class SeriesUploadData {
//   // Main series info
//   File? seriesPosterFile;
//   String? title;
//   String? description;
//   String? seasonNumber;
//
//   // Single episode info
//   final EpisodeData episode = EpisodeData();
// }
//
//
// class UploadSeriesScreen extends StatefulWidget {
//   // Now, the seriesData is not a required parameter and can be null.
//   final SeriesUploadData? seriesData;
//
//   const UploadSeriesScreen({Key? key, this.seriesData}) : super(key: key);
//
//   @override
//   _UploadSeriesScreenState createState() => _UploadSeriesScreenState();
// }
//
// class _UploadSeriesScreenState extends State<UploadSeriesScreen> {
//   // Initialize a new data object if none is passed.
//   late SeriesUploadData _seriesData;
//
//   final TextEditingController _titleController = TextEditingController();
//   final TextEditingController _seasonController = TextEditingController();
//   final TextEditingController _descriptionController = TextEditingController();
//   final TextEditingController _castController = TextEditingController();
//   final TextEditingController _directorController = TextEditingController();
//   final TextEditingController _writerController = TextEditingController();
//   final TextEditingController _contentAdvisoryController = TextEditingController();
//   final TextEditingController _tagsController = TextEditingController();
//   final TextEditingController _languageController = TextEditingController();
//
//   // final List<String> _genres = ['Action', 'Comedy', 'Drama', 'Horror', 'Sci-Fi'];
//   List<String> _genres = ['Action',
//     'Comedy', 'Drama', 'Horror' , 'Romantic' , 'LGBTQ' , 'Religious', 'Documentary','Foreign',
//     'Kids & Family' , 'Thriller' , 'Science Fiction' , 'Historical' , 'Fantasy'];
//   List<String> _selectedGenres = [];
//   List<String> _languages = [];
//   String _contentRating = '';
//
//   @override
//   void initState() {
//     super.initState();
//     // Use the passed data, or create a new empty one
//     _seriesData = widget.seriesData ?? SeriesUploadData();
//
//     // Pre-fill from existing data if available
//     _titleController.text = _seriesData.title ?? '';
//     _seasonController.text = _seriesData.seasonNumber ?? '';
//     _descriptionController.text = _seriesData.description ?? '';
//     _castController.text = _seriesData.episode.cast.join(', ');
//     _directorController.text = _seriesData.episode.directorName ?? '';
//     _writerController.text = _seriesData.episode.writerName ?? '';
//     _contentAdvisoryController.text = _seriesData.episode.contentAdvisory ?? '';
//     _tagsController.text = _seriesData.episode.tags.join(', ');
//     _selectedGenres = _seriesData.episode.genre;
//     _languages = _seriesData.episode.languages;
//     _contentRating = _seriesData.episode.contentRating ?? '';
//   }
//
//   Future<void> _pickPoster() async {
//     final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       setState(() {
//         _seriesData.seriesPosterFile = File(pickedFile.path);
//       });
//     }
//   }
//
//   @override
//   void dispose() {
//     _titleController.dispose();
//     _seasonController.dispose();
//     _descriptionController.dispose();
//     _castController.dispose();
//     _directorController.dispose();
//     _writerController.dispose();
//     _contentAdvisoryController.dispose();
//     _tagsController.dispose();
//     _languageController.dispose();
//     super.dispose();
//   }
//
//   Widget _buildTextField(String label, TextEditingController controller) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//       child: TextField(
//         controller: controller,
//         decoration: InputDecoration(
//           labelText: label,
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildGenreChips() {
//     return Padding(
//
//       padding: EdgeInsets.symmetric(horizontal: 20),
//       child: Container(
//         height: 60,
//         padding: const EdgeInsets.symmetric(horizontal: 20),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: Colors.black, width: 1),
//         ),
//         child: DropdownButtonHideUnderline(
//           child: DropdownButton<String>(
//             value: _selectedGenres.isNotEmpty ? _selectedGenres.first : null,
//             hint: const Text(
//               "Select Genre",
//               style: TextStyle(color: Colors.black),
//             ),
//             icon: const Icon(Icons.arrow_drop_down, color: Colors.black),
//             isExpanded: true,
//             items: _genres.map((genre) {
//               return DropdownMenuItem<String>(
//                 value: genre,
//                 child: Text(
//                   genre,
//                   style: const TextStyle(color: Colors.black),
//                 ),
//               );
//             }).toList(),
//             onChanged: (value) {
//               setState(() {
//                 _selectedGenres
//                   ..clear()
//                   ..add(value!);
//               });
//             },
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildLanguageSection() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text("Languages", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xff2C2D54))),
//           const SizedBox(height: 10),
//           Wrap(
//             spacing: 10,
//             children: _languages.map((lang) => Chip(
//               label: Text(lang),
//               onDeleted: () {
//                 setState(() {
//                   _languages.remove(lang);
//                 });
//               },
//             )).toList(),
//           ),
//           const SizedBox(height: 10),
//           Row(
//             children: [
//               Expanded(
//                 child: TextField(
//                   controller: _languageController,
//                   decoration: InputDecoration(
//                     labelText: 'Add Language',
//                     border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//                   ),
//                 ),
//               ),
//               IconButton(
//                 icon: const Icon(Icons.add),
//                 onPressed: () {
//                   final lang = _languageController.text.trim();
//                   if (lang.isNotEmpty && !_languages.contains(lang)) {
//                     setState(() {
//                       _languages.add(lang);
//                       _languageController.clear();
//                     });
//                   }
//                 },
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildContentRating() {
//     final ratings = ['All Songs', '13+ (Teen)', '18+ (Adult)', 'R', 'NC-17', 'V-Y', 'TV-Y7' , 'TV-G',
//     'TV-PG' , 'TV-14' , 'TV-MA C' , 'C8', 'G'
//     ];
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Padding(
//             padding: EdgeInsets.only(left: 10.0, right: 20.0, bottom: 4),
//             child: Text("Content Rating", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xff2C2D54))),
//           ),
//           const SizedBox(height: 10),
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Row(
//               children: ratings.map((rating) {
//                 return Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Radio<String>(
//                       value: rating,
//                       groupValue: _contentRating,
//                       onChanged: (value) {
//                         setState(() {
//                           _contentRating = value!;
//                         });
//                       },
//                     ),
//                     Text(rating),
//                     const SizedBox(width: 10),
//                   ],
//                 );
//               }).toList(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _navigateToEpisodeScreen() {
//     // Collect all data before navigating
//     _seriesData.title = _titleController.text;
//     _seriesData.seasonNumber = _seasonController.text;
//     _seriesData.description = _descriptionController.text;
//
//     _seriesData.episode.cast = _castController.text.split(',').map((e) => e.trim()).toList();
//     _seriesData.episode.directorName = _directorController.text;
//     _seriesData.episode.writerName = _writerController.text;
//     _seriesData.episode.contentAdvisory = _contentAdvisoryController.text;
//     _seriesData.episode.tags = _tagsController.text.split(',').map((e) => e.trim()).toList();
//     _seriesData.episode.genre = _selectedGenres;
//     _seriesData.episode.languages = _languages;
//     _seriesData.episode.contentRating = _contentRating;
//
//     // Navigate to the final upload screen, passing the same data object
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => UploadEpisodeScreen(seriesData: _seriesData),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         title: const Text('Upload Series', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 8),
//             GestureDetector(
//               onTap: _pickPoster,
//               child: Center(
//                 child: Container(
//                   width: MediaQuery.of(context).size.width * 0.4,
//                   height: 200,
//                   decoration: BoxDecoration(
//                     color: const Color(0xffEBEBF5),
//                     borderRadius: BorderRadius.circular(12),
//                     border: Border.all(color: Colors.grey.shade400, width: 1),
//                   ),
//                   child: _seriesData.seriesPosterFile == null
//                       ? Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(Icons.add, size: 48, color: Colors.grey.shade600),
//                         const SizedBox(height: 8),
//                         Text('Tap to add poster', style: TextStyle(color: Colors.grey.shade600, fontSize: 16)),
//                       ],
//                     ),
//                   )
//                       : ClipRRect(
//                     borderRadius: BorderRadius.circular(12),
//                     child: Image.file(
//                       _seriesData.seriesPosterFile!,
//                       fit: BoxFit.cover,
//                       width: double.infinity,
//                       height: double.infinity,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 8),
//             const Center(child: Text("Add a Poster")),
//             const SizedBox(height: 16),
//             const Text('Title', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 8),
//             TextField(
//               controller: _titleController,
//               decoration: InputDecoration(
//                 hintText: 'Add Title',
//                 hintStyle: TextStyle(color: Colors.grey.shade500),
//                 border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//               ),
//             ),
//             const SizedBox(height: 16),
//             const Text('Season', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 8),
//             TextField(
//               controller: _seasonController,
//               decoration: InputDecoration(
//                 hintText: 'Add Season Number or Name',
//                 hintStyle: TextStyle(color: Colors.grey.shade500),
//                 border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//               ),
//             ),
//             const SizedBox(height: 16),
//             const Text('Description', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 8),
//             TextField(
//               controller: _descriptionController,
//               maxLines: 4,
//               decoration: InputDecoration(
//                 hintText: 'Add Short description',
//                 hintStyle: TextStyle(color: Colors.grey.shade500),
//                 border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//               ),
//             ),
//             const SizedBox(height: 24),
//             const Text("Cast", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xff2C2D54))),
//             _buildTextField('Cast (comma-separated)', _castController),
//             const Text("Director Name", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xff2C2D54))),
//             _buildTextField('Director Name', _directorController),
//             const Text("Writer Name", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xff2C2D54))),
//             _buildTextField('Writer Name', _writerController),
//             const Text("Content Advisory", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xff2C2D54))),
//             _buildTextField('Content Advisory', _contentAdvisoryController),
//             const Text("Tags", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xff2C2D54))),
//             _buildTextField('Tags (comma-separated)', _tagsController),
//             const SizedBox(height: 10),
//             const Text("Select Genre", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xff2C2D54))),
//             _buildGenreChips(),
//             const SizedBox(height: 10),
//             _buildLanguageSection(),
//             const SizedBox(height: 10),
//             _buildContentRating(),
//             const SizedBox(height: 10),
//             SizedBox(
//               width: MediaQuery.of(context).size.width * 0.9,
//               height: 61,
//               child: ElevatedButton(
//                 onPressed: () {
//                   if (_titleController.text.isEmpty ||
//                       _seasonController.text.isEmpty ||
//                       _descriptionController.text.isEmpty ||
//                       _seriesData.seriesPosterFile == null) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(content: Text('Please fill all mandatory fields and add a poster.')),
//                     );
//                     return;
//                   }
//                   _navigateToEpisodeScreen();
//                 },
//                 child: const Text("Continue", style: TextStyle(color: Colors.white)),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xff7379BA),
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 8),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';



class EpisodeData {
  String? episodePosterPath;
  String? episodeVideoPath;
  String? directorName;
  String? writerName;
  String? contentAdvisory;

  String? contentRating;
  List<String> cast = [];
  List<String> tags = [];
  List<String> genre = [];
  List<String> languages = [];
  // NEW: Added properties for the new features
  bool requiresDonation = false;
  bool isAgeRestricted = false;
  bool hideComments = false;

}

class SeriesUploadData {
  File? seriesPosterFile;
  String? title;
  String? description;
  String? seasonNumber;

  final EpisodeData episode = EpisodeData();
}

class UploadSeriesScreen extends StatefulWidget {
  final SeriesUploadData? seriesData;

  const UploadSeriesScreen({Key? key, this.seriesData}) : super(key: key);

  @override
  _UploadSeriesScreenState createState() => _UploadSeriesScreenState();
}

class _UploadSeriesScreenState extends State<UploadSeriesScreen> {
  late SeriesUploadData _seriesData;

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _seasonController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _castController = TextEditingController();
  final TextEditingController _directorController = TextEditingController();
  final TextEditingController _writerController = TextEditingController();
  final TextEditingController _contentAdvisoryController = TextEditingController();
  final TextEditingController _tagsController = TextEditingController();
  final TextEditingController _languageController = TextEditingController();

  List<String> _genres = ['Action',
    'Comedy', 'Drama', 'Horror' , 'Romantic' , 'LGBTQ' , 'Religious', 'Documentary','Foreign',
    'Kids & Family' , 'Thriller' , 'Science Fiction' , 'Historical' , 'Fantasy'];
  List<String> _selectedGenres = [];
  List<String> _languages = [];
  String _contentRating = '';

  bool _isAgeRestricted = false;
  bool _requiresDonation = false;
  bool _hideComments = false;

  // Error states for text fields
  String? _titleError;
  String? _seasonError;
  String? _descriptionError;
  String? _castError;
  String? _directorError;
  String? _writerError;
  String? _contentAdvisoryError;
  String? _tagsError;

  @override
  void initState() {
    super.initState();
 
    _seriesData = widget.seriesData ?? SeriesUploadData();
    _titleController.text = _seriesData.title ?? '';
    _seasonController.text = _seriesData.seasonNumber ?? '';
    _descriptionController.text = _seriesData.description ?? '';
    _castController.text = _seriesData.episode.cast.join(', ');
    _directorController.text = _seriesData.episode.directorName ?? '';
    _writerController.text = _seriesData.episode.writerName ?? '';
    _contentAdvisoryController.text = _seriesData.episode.contentAdvisory ?? '';
    _tagsController.text = _seriesData.episode.tags.join(', ');
    _selectedGenres = _seriesData.episode.genre;
    _languages = _seriesData.episode.languages;
    _contentRating = _seriesData.episode.contentRating ?? '';
    _isAgeRestricted = _seriesData.episode.isAgeRestricted;
    _requiresDonation = _seriesData.episode.requiresDonation;
    _hideComments = _seriesData.episode.hideComments;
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

  // Success dialog for file selection
  void _showFileSelectedDialog(String fileType) {
    _showBeautifulDialog(
      title: 'File Selected',
      message: '$fileType has been selected successfully!',
      isError: false,
    );
  }

  Future<void> _pickPoster() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _seriesData.seriesPosterFile = File(pickedFile.path);
      });
      _showFileSelectedDialog('Series poster');
    }
  }

  // Clear error when user starts typing
  void _clearError(TextEditingController controller, Function(String?) setError) {
    if (controller.text.isNotEmpty) {
      setError(null);
    }
  }

  // Validation methods
  bool _validateStep() {
    bool isValid = true;

    // Clear previous errors
    setState(() {
      _titleError = null;
      _seasonError = null;
      _descriptionError = null;
      _castError = null;
      _directorError = null;
      _writerError = null;
      _contentAdvisoryError = null;
      _tagsError = null;
    });

    // Validate text fields
    if (_titleController.text.isEmpty) {
      setState(() => _titleError = 'Title is required');
      isValid = false;
    }

    if (_seasonController.text.isEmpty) {
      setState(() => _seasonError = 'Season is required');
      isValid = false;
    }

    if (_descriptionController.text.isEmpty) {
      setState(() => _descriptionError = 'Description is required');
      isValid = false;
    }

    if (_castController.text.isEmpty) {
      setState(() => _castError = 'Cast information is required');
      isValid = false;
    }

    if (_directorController.text.isEmpty) {
      setState(() => _directorError = 'Director name is required');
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

    // Validate file fields with alert dialogs
    if (_seriesData.seriesPosterFile == null) {
      _showBeautifulDialog(
        title: 'Missing Poster',
        message: 'Please select a series poster image.',
        isError: true,
      );
      isValid = false;
    }

    // Validate other required fields with alert dialogs
    if (_selectedGenres.isEmpty) {
      _showBeautifulDialog(
        title: 'Missing Genre',
        message: 'Please select at least one genre for your series.',
        isError: true,
      );
      isValid = false;
    }

    if (_languages.isEmpty) {
      _showBeautifulDialog(
        title: 'Missing Languages',
        message: 'Please add at least one language for your series.',
        isError: true,
      );
      isValid = false;
    }

    if (_contentRating.isEmpty) {
      _showBeautifulDialog(
        title: 'Missing Content Rating',
        message: 'Please select a content rating for your series.',
        isError: true,
      );
      isValid = false;
    }

    return isValid;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _seasonController.dispose();
    _descriptionController.dispose();
    _castController.dispose();
    _directorController.dispose();
    _writerController.dispose();
    _contentAdvisoryController.dispose();
    _tagsController.dispose();
    _languageController.dispose();
    super.dispose();
  }

  Widget _buildTextField(
    
    
    String label, TextEditingController controller, String? errorText) {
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
                  case 'Title':
                    _titleError = error;
                    break;
                  case 'Season':
                    _seasonError = error;
                    break;
                  case 'Description':
                    _descriptionError = error;
                    break;
                  case 'Cast':
                    _castError = error;
                    break;
                  case 'Director Name':
                    _directorError = error;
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
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              errorText: errorText,
              errorStyle: const TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
          if (errorText != null) const SizedBox(height: 4),
        ],
      ),
    );
  }



  Widget _buildTextFieldSeason(
    
    
    String label, TextEditingController controller, String? errorText) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            keyboardType: TextInputType.number,
            controller: controller,
            onChanged: (value) => _clearError(controller, (error) {
              setState(() {
                switch (label) {
                  case 'Title':
                    _titleError = error;
                    break;
                  case 'Season':
                    _seasonError = error;
                    break;
                  case 'Description':
                    _descriptionError = error;
                    break;
                  case 'Cast':
                    _castError = error;
                    break;
                  case 'Director Name':
                    _directorError = error;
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
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              errorText: errorText,
              errorStyle: const TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
          if (errorText != null) const SizedBox(height: 4),
        ],
      ),
    );
  }


  Widget _buildGenreChips() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Select up to 3 Genres *", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xff2C2D54))),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8.0,
            runSpacing: 4.0,
            children: _genres.map((genre) {
              final isSelected = _selectedGenres.contains(genre);
              return FilterChip(
                label: Text(genre),
                selected: isSelected,
                onSelected: (bool selected) {
                  setState(() {
                    if (selected) {
                      if (_selectedGenres.length < 3) {
                        _selectedGenres.add(genre);
                      } else {
                        _showBeautifulDialog(
                          title: 'Maximum Genres Reached',
                          message: 'You can select a maximum of 3 genres.',
                          isError: true,
                        );



                      }
                    } else {
                      _selectedGenres.remove(genre);
                    }
                  });
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Languages *", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xff2C2D54))),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            children: _languages.map((lang) => Chip(
              label: Text(lang),
              onDeleted: () {
                setState(() {
                  _languages.remove(lang);
                });
              },
            )).toList(),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _languageController,
                  decoration: InputDecoration(
                    labelText: 'Add Language *',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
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
    final ratings = ['All Songs', '13+ (Teen)', '18+ (Adult)', 'R', 'NC-17',
      'V-Y', 'TV-Y7' , 'TV-G', 'TV-PG' , 'TV-14' , 'TV-MA C' , 'C8', 'G'
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 10.0, right: 20.0, bottom: 4),
            child: Text("Content Rating *", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xff2C2D54))),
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

  void _navigateToEpisodeScreen() {
    if (!_validateStep()) {
      return;
    }

    // Collect all data before navigating
    _seriesData.title = _titleController.text;
    _seriesData.seasonNumber = _seasonController.text;
    _seriesData.description = _descriptionController.text;

    _seriesData.episode.cast = _castController.text.split(',').map((e) => e.trim()).toList();
    _seriesData.episode.directorName = _directorController.text;
    _seriesData.episode.writerName = _writerController.text;
    _seriesData.episode.contentAdvisory = _contentAdvisoryController.text;
    _seriesData.episode.tags = _tagsController.text.split(',').map((e) => e.trim()).toList();
    _seriesData.episode.genre = _selectedGenres;
    _seriesData.episode.languages = _languages;
    _seriesData.episode.contentRating = _contentRating;

    // NEW: Assign the values from the new switches
    _seriesData.episode.isAgeRestricted = _isAgeRestricted;
    _seriesData.episode.requiresDonation = _requiresDonation;
    _seriesData.episode.hideComments = _hideComments;

    // Navigate to the final upload screen, passing the same data object
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => UploadEpisodeScreen(seriesData: _seriesData),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Upload Series', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            GestureDetector(
              onTap: _pickPoster,
              child: Center(
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.4,
                  height: 200,
                  decoration: BoxDecoration(
                    color: const Color(0xffEBEBF5),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade400, width: 1),
                  ),
                  child: _seriesData.seriesPosterFile == null
                      ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add, size: 48, color: Colors.grey.shade600),
                        const SizedBox(height: 8),
                        Text('Tap to add poster *', style: TextStyle(color: Colors.grey.shade600, fontSize: 16)),
                      ],
                    ),
                  )
                      : ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(
                      _seriesData.seriesPosterFile!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Center(child: Text("Add a Poster *")),
            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text('Title *', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            _buildTextField('Title', _titleController, _titleError),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text('Season *', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            _buildTextFieldSeason('Season', _seasonController, _seasonError, ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text('Description *', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            _buildTextField('Description', _descriptionController, _descriptionError),
            const SizedBox(height: 24),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text("Cast *", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xff2C2D54))),
            ),
            _buildTextField('Cast (comma-separated)', _castController, _castError),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text("Director Name *", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xff2C2D54))),
            ),
            _buildTextField('Director Name', _directorController, _directorError),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text("Writer Name *", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xff2C2D54))),
            ),
            _buildTextField('Writer Name', _writerController, _writerError),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text("Content Advisory *", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xff2C2D54))),
            ),
            _buildTextField('Content Advisory', _contentAdvisoryController, _contentAdvisoryError),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text("Tags *", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xff2C2D54))),
            ),
            _buildTextField('Tags (comma-separated)', _tagsController, _tagsError),
            const SizedBox(height: 10),
            _buildGenreChips(),
            const SizedBox(height: 10),
            _buildLanguageSection(),
            const SizedBox(height: 10),
            _buildContentRating(),

            // NEW: Added the requested features above the Continue button
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text("Content Settings", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xff2C2D54))),
            ),
            const SizedBox(height: 10),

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
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              height: 61,
              child: ElevatedButton(
                onPressed: _navigateToEpisodeScreen,
                child: const Text("Continue", style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff7379BA),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class UploadEpisodeScreen extends StatefulWidget {
  final SeriesUploadData seriesData;

  const UploadEpisodeScreen({Key? key, required this.seriesData}) : super(key: key);

  @override
  _UploadEpisodeScreenState createState() => _UploadEpisodeScreenState();
}

class _UploadEpisodeScreenState extends State<UploadEpisodeScreen> {
  bool _isLoading = false;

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

  // Success dialog for file selection
  void _showFileSelectedDialog(String fileType) {
    _showBeautifulDialog(
      title: 'File Selected',
      message: '$fileType has been selected successfully!',
      isError: false,
    );
  }

  // Validation for episode screen
  bool _validateEpisode() {
    if (widget.seriesData.episode.episodePosterPath == null) {
      _showBeautifulDialog(
        title: 'Missing Episode Poster',
        message: 'Please select an episode poster image.',
        isError: true,
      );
      return false;
    }

    if (widget.seriesData.episode.episodeVideoPath == null) {
      _showBeautifulDialog(
        title: 'Missing Episode Video',
        message: 'Please select an episode video file.',
        isError: true,
      );
      return false;
    }

    return true;
  }

  Future<void> _pickPoster() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        widget.seriesData.episode.episodePosterPath = pickedFile.path;
      });
      _showFileSelectedDialog('Episode poster');
    }
  }

  Future<void> _pickVideo() async {
    final pickedFile = await ImagePicker().pickVideo(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        widget.seriesData.episode.episodeVideoPath = pickedFile.path;
      });
      _showFileSelectedDialog('Episode video');
    }
  }

  // The new function that handles the dialog and upload logic
  Future<void> _handleUpload() async {
    // Validate episode files first
    if (!_validateEpisode()) {
      return;
    }

    // First, show the terms and conditions dialog
    final bool agreed = await _showTermsDialog();

    // If the user agreed, proceed with the upload
    if (agreed) {
      await _uploadSeries();
    }
  }

  Future<void> _uploadSeries() async {
    setState(() {
      _isLoading = true;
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

    // API URL and request setup
    const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/users/upload-series";
    final uri = Uri.parse(apiUrl);
    final request = http.MultipartRequest('POST', uri);

    // Add the authorization header
    request.headers['Authorization'] = 'Bearer $token';

    // Add the text fields
    request.fields['title'] = widget.seriesData.title ?? '';
    request.fields['description'] = widget.seriesData.description ?? '';

    // Build the 'seasons' parameter in the required JSON format
    final List<Map<String, dynamic>> seasonsJson = [];
    final List<Map<String, dynamic>> episodesJson = [];

    final episode = widget.seriesData.episode;
    episodesJson.add({
      "episodeNumber": 1, // Hardcoded for a single episode
      "poster": "episodePoster", // Match Postman
      "video": "episodeVideo",   // Match Postman
      "episodeDetails": [
        {
          "cast": episode.cast.join(', '),
          "writerName": episode.writerName ?? '',
          "directorName": episode.directorName ?? '',
          "contentAdvisory": episode.contentAdvisory ?? '',
          "tags": episode.tags,
          "genre": episode.genre,
          "languages": episode.languages,
          "contentRating": episode.contentRating ?? '',
        }
      ]
    });

    seasonsJson.add({
      "seasonNumber": int.parse(widget.seriesData.seasonNumber ?? '1'),
      "poster": "seasonPoster", // Match Postman
      "episodes": episodesJson,
    });

    // Add the serialized seasons JSON to the request
    request.fields['seasons'] = jsonEncode(seasonsJson);

    // Add the file fields (series/season poster, episode poster, episode video)
    if (widget.seriesData.seriesPosterFile != null) {
      request.files.add(
        await http.MultipartFile.fromPath('seasonPoster', widget.seriesData.seriesPosterFile!.path),
      );
    }
    if (widget.seriesData.episode.episodePosterPath != null) {
      request.files.add(
        await http.MultipartFile.fromPath('episodePoster', widget.seriesData.episode.episodePosterPath!),
      );
    }
    if (widget.seriesData.episode.episodeVideoPath != null) {
      request.files.add(
        await http.MultipartFile.fromPath('episodeVideo', widget.seriesData.episode.episodeVideoPath!),
      );
    }

    try {
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      final responseBody = jsonDecode(response.body);

      if (response.statusCode == 201) {
        _showBeautifulDialog(
          title: 'Upload Successful',
          message: 'Your series has been uploaded successfully!',
          isError: false,
          onConfirm: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const NavigationScreen()),
            );
          },
        );
      } else {
        _showBeautifulDialog(
          title: 'Upload Failed',
          message: 'Failed to upload series. Error: ${responseBody['message']}',
          isError: true,
        );
      }
    } catch (e) {
      _showBeautifulDialog(
        title: 'Upload Error',
        message: 'An error occurred: $e',
        isError: true,
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Add Episode', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                GestureDetector(
                  onTap: _pickPoster,
                  child: Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade400),
                    ),
                    child: widget.seriesData.episode.episodePosterPath != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(File(widget.seriesData.episode.episodePosterPath!), fit: BoxFit.cover)
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add_photo_alternate, size: 50, color: Colors.grey.shade600),
                              const SizedBox(height: 8),
                              Text('Tap to add episode poster *', style: TextStyle(color: Colors.grey.shade600)),
                            ],
                          ),
                  ),
                ),
                const SizedBox(height: 16),
                const Center(child: Text("Add Episode Poster *")),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: _pickVideo,
                  child: Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade400),
                    ),
                    child: widget.seriesData.episode.episodeVideoPath != null
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.check_circle, size: 50, color: Colors.green),
                              const SizedBox(height: 8),
                              Text('Episode video selected', style: TextStyle(color: Colors.green)),
                            ],
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.videocam, size: 50, color: Colors.grey.shade600),
                              const SizedBox(height: 8),
                              Text('Tap to add episode video *', style: TextStyle(color: Colors.grey.shade600)),
                            ],
                          ),
                  ),
                ),
                const SizedBox(height: 16),
                const Center(child: Text("Add Episode Video *")),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _isLoading ? null : _handleUpload,
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Upload Series', style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff7379BA),
                    minimumSize: const Size(double.infinity, 50),
                  ),
                )
              ],
            ),
          ),
          if (_isLoading)
            Container(
              color: Colors.black54,
              child: const Center(child: CircularProgressIndicator()),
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
}

//
// Widget _buildGenreChips() {
//   return SizedBox(
//     height: 60,
//     child: ListView(
//       scrollDirection: Axis.horizontal,
//       children: _genres.map((genre) {
//         final isSelected = _selectedGenres.contains(genre);
//         return Padding(
//           padding: const EdgeInsets.only(right: 10),
//           child: ChoiceChip(
//             label: Text(genre),
//             selected: isSelected,
//             onSelected: (selected) {
//               setState(() {
//                 if (selected) {
//                   _selectedGenres.add(genre);
//                 } else {
//                   _selectedGenres.remove(genre);
//                 }
//               });
//             },
//             selectedColor: const Color(0xff7379BA),
//             backgroundColor: Colors.white,
//             labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//           ),
//         );
//       }).toList(),
//     ),
//   );
// }