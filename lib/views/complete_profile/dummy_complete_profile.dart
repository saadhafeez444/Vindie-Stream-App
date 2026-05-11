import 'dart:developer';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:country_picker/country_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';

import '../../model/user_model_profile.dart';
import '../home_screen/home_screen.dart';

class CompleteProfileSocialLogIn extends StatefulWidget {
  final UserModelProfile userModel;
  final User firebaseUser;

  const CompleteProfileSocialLogIn({super.key, required this.userModel, required this.firebaseUser});

  @override
  State<CompleteProfileSocialLogIn> createState() => _CompleteProfileSocialLogInState();
}

class _CompleteProfileSocialLogInState extends State<CompleteProfileSocialLogIn> {
  TextEditingController fullNameController = TextEditingController();
  TextEditingController aboutMeController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController facebookController = TextEditingController();
  TextEditingController youtubeController = TextEditingController();
  TextEditingController twitterController = TextEditingController();
  TextEditingController linkedInController = TextEditingController();
  TextEditingController instagramController = TextEditingController();

  bool isLoading = false;
  CroppedFile? imageFile;
  String? selectedGender;
  String? selectedCountryCode;
  String? selectedCountry;
  void showSuccessDialog() {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                "assets/images/app_logo.png",
                width: 70,
                height: 70,
              ),
              SizedBox(height: 8),
              Text(
                "Profile Completed Successfully!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        HomeScreen(
                          // userModel: widget.userModel,
                          // firebaseUser: widget.firebaseUser,
                        ),
                  ),
                );
              },
              child: Text(
                'Next',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void checkValues() {
    String fullname = fullNameController.text.trim();
    String aboutMe = aboutMeController.text.trim();
    String phoneNumber = phoneNumberController.text.trim();

    if (fullname.isEmpty || aboutMe.isEmpty || phoneNumber.isEmpty || imageFile == null || selectedGender == null || selectedCountry == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please fill all fields and upload a profile picture")),
      );
    } else {
      log("Uploading data...");
      uploadData();
    }
  }

  void uploadData() async {
    setState(() {
      isLoading = true;
    });

    try {
      File file = File(imageFile!.path);
      UploadTask uploadTask = FirebaseStorage.instance.ref("profilePictures").child(widget.userModel.uid!).putFile(file);
      TaskSnapshot snapshot = await uploadTask;
      String imageUrl = await snapshot.ref.getDownloadURL();

      widget.userModel.fullname = fullNameController.text.trim();
      widget.userModel.profilepic = imageUrl;
      widget.userModel.aboutMe = aboutMeController.text.trim();
      widget.userModel.phoneNumber = "$selectedCountryCode ${phoneNumberController.text.trim()}";
      widget.userModel.gender = selectedGender!;
      widget.userModel.country = selectedCountry!;
      widget.userModel.facebook = facebookController.text.trim();
      widget.userModel.youtube = youtubeController.text.trim();
      widget.userModel.twitter = twitterController.text.trim();
      widget.userModel.linkedin = linkedInController.text.trim();
      widget.userModel.instagram = instagramController.text.trim();

      await FirebaseFirestore.instance.collection("users").doc(widget.userModel.uid).set(widget.userModel.toMap());

      setState(() {
        isLoading = false;
      });

      showSuccessDialog();
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error uploading data: $e")),
      );
    }
  }

  void selectImage(ImageSource source) async {
    XFile? pickedFile = await ImagePicker().pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        imageFile = CroppedFile(pickedFile.path);
      });
    }
  }

  void showCountryPickerDialog() {
    showCountryPicker(
      context: context,
      onSelect: (Country country) {
        setState(() {
          selectedCountry = country.name;
          selectedCountryCode = "+${country.phoneCode}";
        });
      },
    );
  }

  void showPhotoOptions() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text("Upload Profile Picture"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                onTap: () {
                  Navigator.pop(context);
                  selectImage(ImageSource.gallery);
                },
                leading: Icon(Icons.photo),
                title: Text("Select from Gallery"),
              ),
              ListTile(
                onTap: () {
                  Navigator.pop(context);
                  selectImage(ImageSource.camera);
                },
                leading: Icon(Icons.camera_alt),
                title: Text("Take a Photo"),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Complete Profile", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            GestureDetector(
              onTap: showPhotoOptions,
              child: CircleAvatar(
                radius: 65,
                backgroundImage: imageFile != null
                    ? FileImage(File(imageFile!.path))
                    : AssetImage('assets/images/profileImg.png') as ImageProvider,
                child: imageFile == null ? Icon(Icons.camera_alt, size: 50, color: Colors.white) : null,
              ),
            ),
            SizedBox(height: 20),

            buildTextField("Full Name", Icons.person, fullNameController),
            buildTextField("About Me", Icons.info_outline, aboutMeController),

            // Phone Number
            Row(
              children: [
                GestureDetector(
                  onTap: showCountryPickerDialog,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                    decoration: BoxDecoration(border: Border.all(color: Colors.grey), borderRadius: BorderRadius.circular(8)),
                    child: Text(selectedCountryCode ?? "+", style: TextStyle(fontSize: 16)),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(child: buildTextField("Phone Number", Icons.phone, phoneNumberController, isNumber: true)),
              ],
            ),

            // Gender Selection
            DropdownButtonFormField<String>(
              decoration: InputDecoration(prefixIcon: Icon(Icons.person_outline), border: OutlineInputBorder()),
              hint: Text("Select Gender"),
              items: ["Male", "Female", "Other"].map((gender) => DropdownMenuItem(value: gender, child: Text(gender))).toList(),
              onChanged: (value) => setState(() => selectedGender = value),
            ),
            SizedBox(height: 10),

            buildTextField("Facebook", Icons.facebook, facebookController),
            buildTextField("YouTube", Icons.video_collection, youtubeController),
            buildTextField("Twitter", Icons.wifi, twitterController),
            buildTextField("LinkedIn", Icons.work, linkedInController),
            buildTextField("Instagram", Icons.camera_alt, instagramController),

            SizedBox(height: 20),
            ElevatedButton(
              onPressed: checkValues,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                padding: EdgeInsets.symmetric(vertical: 15),
              ),
              child: Text("Submit", style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTextField(String hint, IconData icon, TextEditingController controller, {bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.phone : TextInputType.text,
        decoration: InputDecoration(prefixIcon: Icon(icon), hintText: hint, border: OutlineInputBorder()),
      ),
    );
  }
}