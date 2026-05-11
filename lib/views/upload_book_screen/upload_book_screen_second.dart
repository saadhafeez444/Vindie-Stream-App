import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:open_filex/open_filex.dart';
import 'package:vindie_stream/views/upload_book_screen/upload_book_screen_details.dart';

import '../../widgets/action_button.dart';
import '../upload_video_screen_third/upload_video_screen_third.dart';


class UploadBookScreenSecond extends StatefulWidget {
  final BookUploadData data;
  const UploadBookScreenSecond({super.key, required this.data});

  @override
  State<UploadBookScreenSecond> createState() => _UploadBookScreenSecondState();
}

class _UploadBookScreenSecondState extends State<UploadBookScreenSecond> {
  String? pdfPath;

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

  @override
  void initState() {
    super.initState();
    pdfPath = widget.data.bookPath; // Retain existing path if any
  }

  Future<void> pickPdf() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    if (result != null && result.files.single.path != null) {
      setState(() {
        pdfPath = result.files.single.path!;
      });
      _showFileSelectedDialog('Book PDF');
    }
  }

  void openPdf() {
    if (pdfPath != null) {
      OpenFilex.open(pdfPath!);
    }
  }

  // Validation method
  bool _validateStep() {
    if (pdfPath == null) {
      _showBeautifulDialog(
        title: 'Missing Book File',
        message: 'Please select a PDF file for your book.',
        isError: true,
      );
      return false;
    }
    return true;
  }

  void _navigateToNextScreen() {
    if (!_validateStep()) {
      return;
    }

    // Pass the updated data object to the next screen
    final updatedData = widget.data.copyWith(bookPath: pdfPath);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => UploadBookScreenDetails(data: updatedData),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xfff2f2f7),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.black),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
                const Spacer(),
                const Text(
                  "Upload Book",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                const Spacer(),
                const Text(
                  "2/3",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            const Text(
              "Upload Book *",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                GestureDetector(
                  onTap: pdfPath != null ? openPdf : null,
                  child: Container(
                    width: (width - 60) / 2,
                    height: 100,
                    decoration: BoxDecoration(
                      color: const Color(0xfff2f2f7),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.grey.shade300,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("assets/images/book_img.png",
                            width: 24,
                            height: 24,
                            color: pdfPath != null
                                ? Colors.deepPurple
                                : Colors.grey),
                        const SizedBox(height: 8),
                        Text(
                          pdfPath != null ? "Book Selected" : "Add Book *",
                          style: TextStyle(
                            color: pdfPath != null ? Colors.black : Colors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: pickPdf,
                  child: Container(
                    width: (width - 60) / 2,
                    height: 100,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey.shade300,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.add,
                        size: 30,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
      backgroundColor: Colors.white,
      bottomNavigationBar: Container(
        color: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: CustomActionButton(
                text: "Continue",
                onPressed: _navigateToNextScreen,
                width: MediaQuery.of(context).size.width * 0.91,
                textColor: Colors.white,
                fontSize: 16,
                height: 61,
              ),
            ),
            const SizedBox(height: 7),
          ],
        ),
      ),
    );
  }
}