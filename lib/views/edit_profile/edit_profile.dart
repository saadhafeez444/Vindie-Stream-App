// import 'dart:io';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:lottie/lottie.dart';
//
// import '../../model/user_model_profile.dart';
//
// class EditProfileScreen extends StatefulWidget {
//   final UserModelProfile userModel;
//
//   const EditProfileScreen({super.key, required this.userModel});
//
//   @override
//   State<EditProfileScreen> createState() => _EditProfileScreenState();
// }
//
// class _EditProfileScreenState extends State<EditProfileScreen> {
//   TextEditingController fullNameController = TextEditingController();
//   TextEditingController aboutMeController = TextEditingController();
//   TextEditingController phoneController = TextEditingController();
//   TextEditingController facebookController = TextEditingController();
//   TextEditingController youtubeController = TextEditingController();
//   TextEditingController twitterController = TextEditingController();
//   TextEditingController linkedinController = TextEditingController();
//   TextEditingController instagramController = TextEditingController();
//
//   File? newProfileImage;
//   bool isLoading = false;
//
//   @override
//   void initState() {
//     super.initState();
//     fullNameController.text = widget.userModel.fullname ?? "";
//     aboutMeController.text = widget.userModel.aboutMe ?? "";
//     phoneController.text = widget.userModel.phoneNumber ?? "";
//     facebookController.text = widget.userModel.facebook ?? "";
//     youtubeController.text = widget.userModel.youtube ?? "";
//     twitterController.text = widget.userModel.twitter ?? "";
//     linkedinController.text = widget.userModel.linkedin ?? "";
//     instagramController.text = widget.userModel.instagram ?? "";
//   }
//
//   void pickImage() async {
//     final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       setState(() {
//         newProfileImage = File(pickedFile.path);
//       });
//     }
//   }
//
//   void updateProfile() async {
//     setState(() {
//       isLoading = true;
//     });
//
//     String? imageUrl = widget.userModel.profilepic;
//     if (newProfileImage != null) {
//       UploadTask uploadTask = FirebaseStorage.instance
//           .ref("profilePictures/${widget.userModel.uid}")
//           .putFile(newProfileImage!);
//       TaskSnapshot snapshot = await uploadTask;
//       imageUrl = await snapshot.ref.getDownloadURL();
//     }
//
//     widget.userModel.fullname = fullNameController.text.trim();
//     widget.userModel.aboutMe = aboutMeController.text.trim();
//     widget.userModel.phoneNumber = phoneController.text.trim();
//     widget.userModel.profilepic = imageUrl;
//     widget.userModel.facebook = facebookController.text.trim();
//     widget.userModel.youtube = youtubeController.text.trim();
//     widget.userModel.twitter = twitterController.text.trim();
//     widget.userModel.linkedin = linkedinController.text.trim();
//     widget.userModel.instagram = instagramController.text.trim();
//
//     await FirebaseFirestore.instance.collection("users").doc(widget.userModel.uid).update(widget.userModel.toMap());
//
//     setState(() {
//       isLoading = false;
//     });
//
//     Navigator.pop(context, widget.userModel);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xff6a11cb),
//       appBar: AppBar(
//         leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back, color: Colors.white,)),
//         title: Text("Edit Profile 🖊️", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
//         backgroundColor: Color(0xff6a11cb),
//         centerTitle: true,
//       ),
//       body: isLoading
//           ? Center(child: Lottie.asset('assets/lottie/loading.json', width: 150))
//           : SingleChildScrollView(
//         padding: EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             GestureDetector(
//               onTap: pickImage,
//               child: CircleAvatar(
//                 radius: 60,
//                 backgroundImage: newProfileImage != null
//                     ? FileImage(newProfileImage!)
//                     : widget.userModel.profilepic != null
//                     ? NetworkImage(widget.userModel.profilepic!) as ImageProvider
//                     : AssetImage('assets/images/profile_placeholder.png'),
//                 child: newProfileImage == null
//                     ? Icon(Icons.camera_alt, size: 40, color: Colors.white)
//                     : null,
//               ),
//             ),
//             SizedBox(height: 20),
//             _buildTextField("Full Name", Icons.person, fullNameController),
//             _buildTextField("About Me", Icons.info_outline, aboutMeController),
//             _buildTextField("Phone Number", Icons.phone, phoneController),
//             _buildTextField("Facebook", Icons.facebook, facebookController),
//             _buildTextField("YouTube", Icons.video_collection, youtubeController),
//             _buildTextField("Twitter", Icons.wifi, twitterController),
//             _buildTextField("LinkedIn", Icons.work, linkedinController),
//             _buildTextField("Instagram", Icons.camera_alt, instagramController),
//             SizedBox(height: 20),
//
//         SizedBox(
//           width: double.infinity,
//           child: ElevatedButton.icon(
//             onPressed: () {
//               updateProfile();
//             },
//             icon: const Icon(Icons.update, color: Colors.black),
//             label: const Text("Save Changes", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,
//                 color: Colors.black)),
//             style: ElevatedButton.styleFrom(
//               backgroundColor:  Colors.blue.shade50,
//               foregroundColor: Colors.white,
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//               padding: const EdgeInsets.symmetric(vertical: 12),
//             ),
//           ),
//         ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTextField(String hint, IconData icon, TextEditingController controller) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 10),
//       child: Container(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(12),
//           color: Colors.white
//         ),
//         child: TextField(
//
//           controller: controller,
//           decoration: InputDecoration(
//             prefixIcon: Icon(icon, color: Colors.deepPurple),
//             hintText: hint,
//             // border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//             border: InputBorder.none
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../model/user_model_profile.dart';

class EditProfileScreen extends StatefulWidget {
  final UserModelProfile userModel;

  const EditProfileScreen({super.key, required this.userModel});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  TextEditingController fullNameController = TextEditingController();
  TextEditingController aboutMeController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController facebookController = TextEditingController();
  TextEditingController youtubeController = TextEditingController();
  TextEditingController twitterController = TextEditingController();
  TextEditingController linkedinController = TextEditingController();
  TextEditingController instagramController = TextEditingController();

  File? newProfileImage;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fullNameController.text = widget.userModel.fullname ?? "";
    aboutMeController.text = widget.userModel.aboutMe ?? "";
    phoneController.text = widget.userModel.phoneNumber ?? "";
    facebookController.text = widget.userModel.facebook ?? "";
    youtubeController.text = widget.userModel.youtube ?? "";
    twitterController.text = widget.userModel.twitter ?? "";
    linkedinController.text = widget.userModel.linkedin ?? "";
    instagramController.text = widget.userModel.instagram ?? "";
  }

  void pickImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        newProfileImage = File(pickedFile.path);
      });
    }
  }

  void updateProfile() async {
    setState(() {
      isLoading = true;
    });

    String? imageUrl = widget.userModel.profilepic;
    if (newProfileImage != null) {
      UploadTask uploadTask = FirebaseStorage.instance
          .ref("profilePictures/${widget.userModel.uid}")
          .putFile(newProfileImage!);
      TaskSnapshot snapshot = await uploadTask;
      imageUrl = await snapshot.ref.getDownloadURL();
    }

    widget.userModel.fullname = fullNameController.text.trim();
    widget.userModel.aboutMe = aboutMeController.text.trim();
    widget.userModel.phoneNumber = phoneController.text.trim();
    widget.userModel.profilepic = imageUrl;
    widget.userModel.facebook = facebookController.text.trim();
    widget.userModel.youtube = youtubeController.text.trim();
    widget.userModel.twitter = twitterController.text.trim();
    widget.userModel.linkedin = linkedinController.text.trim();
    widget.userModel.instagram = instagramController.text.trim();

    await FirebaseFirestore.instance.collection("users").doc(widget.userModel.uid).update(widget.userModel.toMap());

    setState(() {
      isLoading = false;
    });

    _showSuccessDialog();
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text("Profile Update"),
          content: const Text("Profile has been updated successfully."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
              },
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
                Navigator.pop(context, widget.userModel); // Navigate back to previous screen
              },
              child: const Text("Next"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff6a11cb),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Text("Edit Profile 🖊️",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Color(0xff6a11cb),
        centerTitle: true,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator(color: Colors.white))
          : SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: pickImage,
              child: CircleAvatar(
                radius: 60,
                backgroundImage: newProfileImage != null
                    ? FileImage(newProfileImage!)
                    : widget.userModel.profilepic != null
                    ? NetworkImage(widget.userModel.profilepic!) as ImageProvider
                    : AssetImage('assets/images/profile_placeholder.png'),
                child: newProfileImage == null
                    ? Icon(Icons.camera_alt, size: 40, color: Colors.white)
                    : null,
              ),
            ),
            SizedBox(height: 20),
            _buildTextField("Full Name", Icons.person, fullNameController),
            _buildTextField("About Me", Icons.info_outline, aboutMeController),
            _buildTextField("Phone Number", Icons.phone, phoneController),
            _buildTextField("Facebook", Icons.facebook, facebookController),
            _buildTextField("YouTube", Icons.video_collection, youtubeController),
            _buildTextField("Twitter", Icons.wifi, twitterController),
            _buildTextField("LinkedIn", Icons.work, linkedinController),
            _buildTextField("Instagram", Icons.camera_alt, instagramController),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  updateProfile();
                },
                icon: const Icon(Icons.update, color: Colors.black),
                label: const Text("Save Changes",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.black)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade50,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String hint, IconData icon, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: TextField(
          controller: controller,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: Colors.deepPurple),
            hintText: hint,
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}
