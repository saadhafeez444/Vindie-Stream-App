import 'package:flutter/material.dart';

import '../dedicated_dashboard_screen/dedicatent_screen.dart';


class TermsScreen extends StatefulWidget {
  @override
  _TermsScreenState createState() => _TermsScreenState();
}

class _TermsScreenState extends State<TermsScreen> with SingleTickerProviderStateMixin {
  bool isAgreed = false;
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // Animation for the pulsing effect
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
      lowerBound: 0.8,
      upperBound: 1.2,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.8, end: 1.2).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff6a11cb),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 40),

                Center(
                  child: Column(
                    children: [

                      Text(
                        "📜 Terms & Conditions",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Read carefully before using the app!",
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20),

                // Terms List
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white10,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: ListView(
                      children: [
                        termsTile("1. 📌 Overview", "Vindie Stream is a platform for creative storytelling."),
                        termsTile("2. ❌ Prohibited Content", "Includes illegal, harmful, or misleading content."),
                        termsTile("3. 🚫 Violations", "Actions taken for violations include warnings and bans."),
                        termsTile("4. 📩 Reporting", "Users can report content that breaks the rules."),
                        termsTile("5. ⚖️ Ownership", "Creators retain ownership but grant licensing."),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Row(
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
                          style: TextStyle(color: Colors.white, ),

                        ),
                      ),
                    ],
                  ),
                ),
              SizedBox(height: 5,),
                // Accept Button
                GestureDetector(
                  onTap: isAgreed
                      ? () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          backgroundColor: Colors.white,
                          title: Text("Terms Accepted"),
                          content: Text("You have accepted the terms and conditions."),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context); // Close the alert box
                              },
                              child: Text("Skip"),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context); // Close the alert box
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => DadicatedVideos()),
                                );
                              },
                              child: Text("Next"),
                            ),
                          ],
                        );
                      },
                    );
                  }
                      : null, // If not agreed, do nothing
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.9,
                    padding: EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: isAgreed ? Colors.green : Colors.grey,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Center(
                      child: Text(
                        "Accept & Continue",
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget termsTile(String title, String desc) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            SizedBox(height: 5),
            Text(
              desc,
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
