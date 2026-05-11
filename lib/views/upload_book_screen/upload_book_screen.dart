import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:vindie_stream/views/upload_book_screen/upload_book_screen_details.dart';
import 'package:vindie_stream/views/upload_book_screen/upload_book_screen_second.dart';
// class UploadBookScreen extends StatefulWidget {
//   const UploadBookScreen({super.key});
//
//   @override
//   State<UploadBookScreen> createState() => _UploadBookScreenState();
// }
//
// class _UploadBookScreenState extends State<UploadBookScreen> {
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
//
//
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
//                   Navigator.push(context, MaterialPageRoute(builder: (context) => UploadBookScreenSecond()));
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
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         title: const Text('Upload Book' , style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(height: 8),
//               GestureDetector(
//                 onTap: _pickVideo,
//                 child: Center(
//                   child: Container(
//                     width: MediaQuery.of(context).size.width * 0.4,
//                     height: 200,
//                     decoration: BoxDecoration(
//                       color: Color(0xffEBEBF5),
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(
//                         color: Colors.grey.shade400,
//                         width: 1,
//                       ),
//                     ),
//                     child: _selectedVideo == null
//                         ? Center(
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(
//                             Icons.add,
//                             size: 48,
//                             color: Colors.grey.shade600,
//                           ),
//
//                         ],
//                       ),
//                     )
//                         : ClipRRect(
//                       borderRadius: BorderRadius.circular(12),
//                       child: Image.file(
//                         _selectedVideo!,
//                         fit: BoxFit.cover,
//                         width: double.infinity,
//                         height: double.infinity,
//                         errorBuilder: (context, error, stackTrace) => Center(
//                           child: Icon(
//                             Icons.videocam,
//                             size: 48,
//                             color: Colors.grey.shade600,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Center(child: Text("Add a Poster")),
//               const SizedBox(height: 16),
//               const Text(
//                 'Title',
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               TextField(
//                 controller: _descriptionController,
//                 decoration: InputDecoration(
//                   hintText: 'Add Title',
//                   hintStyle: TextStyle(color: Colors.grey.shade500),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12),
//                     borderSide: BorderSide(
//                       color: Colors.grey.shade400,
//                       width: 1,
//                     ),
//                   ),
//                   enabledBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12),
//                     borderSide: BorderSide(
//                       color: Colors.grey.shade400,
//
//                       width: 1,
//                     ),
//                   ),
//                   focusedBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12),
//                     borderSide: BorderSide(
//                       color: Colors.blue.shade400,
//                       width: 2,
//                     ),
//                   ),
//                   contentPadding: const EdgeInsets.symmetric(
//                     horizontal: 16,
//                     vertical: 6,
//                   ),
//                 ),
//                 maxLines: 1,
//               ),
//               const SizedBox(height: 16),
//               const Text(
//                 'Description',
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
//                     hintText: 'Add Short description',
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


class UploadBookScreen extends StatefulWidget {
  const UploadBookScreen({super.key});

  @override
  State<UploadBookScreen> createState() => _UploadBookScreenState();
}

class _UploadBookScreenState extends State<UploadBookScreen> {
  File? _selectedPoster;
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  // Error states for text fields
  String? _titleError;
  String? _descriptionError;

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
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      setState(() {
        _selectedPoster = File(pickedFile.path);
      });
      _showFileSelectedDialog('Book poster');
    }
  }

  // Clear error when user starts typing
  void _clearError(TextEditingController controller, Function(String?) setError) {
    if (controller.text.isNotEmpty) {
      setError(null);
    }
  }

  // Validation method
  bool _validateStep() {
    bool isValid = true;

    // Clear previous errors
    setState(() {
      _titleError = null;
      _descriptionError = null;
    });

    // Validate text fields with red errors below
    if (_titleController.text.isEmpty) {
      setState(() => _titleError = 'Title is required');
      isValid = false;
    }

    if (_descriptionController.text.isEmpty) {
      setState(() => _descriptionError = 'Description is required');
      isValid = false;
    }

    // Validate file with alert dialog
    if (_selectedPoster == null) {
      _showBeautifulDialog(
        title: 'Missing Poster',
        message: 'Please select a poster image for your book.',
        isError: true,
      );
      isValid = false;
    }

    return isValid;
  }

  void _navigateToNextScreen() {
    if (!_validateStep()) {
      return;
    }

    // Pass the collected data to the next screen
    final data = BookUploadData(
      poster: _selectedPoster,
      title: _titleController.text,
      description: _descriptionController.text,
    );
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => UploadBookScreenSecond(data: data),
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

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
              child: ElevatedButton(
                onPressed: _navigateToNextScreen,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Continue",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff7379BA),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
            SizedBox(height: 8),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Upload Book',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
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
                      color: Color(0xffEBEBF5),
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
                            'Add a Poster *',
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
                        errorBuilder: (context, error, stackTrace) =>
                            Center(
                              child: Icon(
                                Icons.error,
                                size: 48,
                                color: Colors.grey.shade600,
                              ),
                            ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Center(child: Text("Add a Poster *")),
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
                onChanged: (value) => _clearError(_titleController, (error) {
                  setState(() => _titleError = error);
                }),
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
                  errorText: _titleError,
                  errorStyle: const TextStyle(color: Colors.red, fontSize: 12),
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
                  onChanged: (value) => _clearError(_descriptionController, (error) {
                    setState(() => _descriptionError = error);
                  }),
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
                    errorText: _descriptionError,
                    errorStyle: const TextStyle(color: Colors.red, fontSize: 12),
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
}