import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../model/user_model_profile.dart';
import '../edit_profile/edit_profile.dart';

class UserProfileScreen extends StatefulWidget {
  final String uid;

  const UserProfileScreen({super.key, required this.uid});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  late Future<UserModelProfile?> userFuture;

  @override
  void initState() {
    super.initState();
    fetchUserData();
  }

  void fetchUserData() {
    setState(() {
      userFuture = FirebaseFirestore.instance.collection("users").doc(widget.uid).get().then(
            (doc) => doc.exists ? UserModelProfile.fromMap(doc.data() as Map<String, dynamic>) : null,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back, color: Colors.white)),
        title: Text("Profile 🎭", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Color(0xff6a11cb),
        elevation: 0,
        centerTitle: true,
      ),
      body: FutureBuilder<UserModelProfile?>(
        future: userFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator()); // Lottie removed, using CircularProgressIndicator
          } else if (snapshot.hasError || !snapshot.hasData) {
            return Center(child: Text("Error loading profile", style: TextStyle(fontSize: 18)));
          }

          UserModelProfile user = snapshot.data!;

          return SingleChildScrollView(
            child: Stack(
              children: [
                Column(
                  children: [
                    Container(
                      height: 180,
                      decoration: BoxDecoration(
                        color: Color(0xff6a11cb),
                        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
                      ),
                    ),
                    SizedBox(height: 80),
                    Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(user.fullname ?? "No Name",
                              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                          SizedBox(height: 8),
                          Text(user.email ?? "No Email", style: TextStyle(fontSize: 16, color: Colors.grey)),
                          SizedBox(height: 16),
                          Text(
                            "📜 About Me",
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                            textAlign: TextAlign.justify,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(user.aboutMe ?? "No bio available", textAlign: TextAlign.center),
                          ),
                          SizedBox(height: 10),
                          _buildProfileItem("📞 Phone", user.phoneNumber),
                          _buildProfileItem("🌍 Country", user.country),
                          _buildProfileItem("🚻 Gender", user.gender),
                          SizedBox(height: 20),
                          _buildSocialLinks(user),
                        ],
                      ),
                    ),
                  ],
                ),
                Positioned(
                  top: 120,
                  left: MediaQuery.of(context).size.width / 2 - 60,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundImage: user.profilepic != null
                        ? NetworkImage(user.profilepic!)
                        : AssetImage('assets/images/profile_placeholder.png') as ImageProvider,
                    backgroundColor: Colors.white,
                  ),
                ),
                Positioned(
                  top: 40,
                  right: 20,
                  child: IconButton(
                    icon: Icon(Icons.edit, size: 30, color: Colors.white),
                    onPressed: () async {
                      // Open Edit Profile Screen and wait for the updated data
                      final updatedUser = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EditProfileScreen(userModel: user),
                        ),
                      );

                      // If user returns updated data, refresh the profile screen
                      if (updatedUser != null) {
                        setState(() {
                          userFuture = Future.value(updatedUser);
                        });
                      }
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildProfileItem(String title, String? value) {
    return Column(
      children: [
        Row(
          children: [
            Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
            Spacer(),
            Text(value ?? "Not available", style: TextStyle(fontSize: 16, color: Colors.grey)),
          ],
        ),
        Divider(),
      ],
    );
  }

  Widget _buildSocialLinks(UserModelProfile user) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: WrapAlignment.center,
      children: [
        if (user.facebook != null) _buildSocialButton("Facebook", Colors.blue, user.facebook!),
        if (user.twitter != null) _buildSocialButton("Twitter", Colors.lightBlue, user.twitter!),
        if (user.instagram != null) _buildSocialButton("Instagram", Colors.pink, user.instagram!),
        if (user.linkedin != null) _buildSocialButton("LinkedIn", Colors.blueAccent, user.linkedin!),
        if (user.youtube != null) _buildSocialButton("YouTube", Colors.red, user.youtube!),
      ],
    );
  }

  Widget _buildSocialButton(String platform, Color color, String url) {
    return ElevatedButton.icon(
      onPressed: () async {
        Uri uri = Uri.parse(url);

        // Check for special deep links for social media apps
        if (platform == "Facebook") {
          uri = Uri.parse("fb://facewebmodal/f?href=$url"); // Opens Facebook app
        } else if (platform == "Twitter") {
          uri = Uri.parse("twitter://user?screen_name=${url.split('/').last}"); // Opens Twitter app
        } else if (platform == "Instagram") {
          uri = Uri.parse("instagram://user?username=${url.split('/').last}"); // Opens Instagram app
        } else if (platform == "LinkedIn") {
          uri = Uri.parse("linkedin://profile/${url.split('/').last}"); // Opens LinkedIn app
        } else if (platform == "YouTube") {
          uri = Uri.parse("youtube://www.youtube.com/channel/${url.split('/').last}"); // Opens YouTube app
        }

        // Try to launch the app first
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        } else {
          // If the app is not installed, open the link in a web browser
          await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
        }
      },
      icon: Icon(Icons.link, color: Colors.white),
      label: Text(platform, style: TextStyle(color: Colors.white)),
      style: ElevatedButton.styleFrom(
          backgroundColor: color, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
    );
  }
}
