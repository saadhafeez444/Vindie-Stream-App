import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../welcome_screen/welcome_screen.dart';
class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  TextEditingController titlectonrl = TextEditingController();
  late AnimationController _controller;
  late Animation<double> _animation;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );
    _controller.forward();
    Timer(Duration(seconds: 3), () {
      // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>
      // NavigationScreen()));
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>
          WelcomeScreen()));
    });
  }
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _getBody(context),
    );
  }
  Widget _getBody(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: 7),
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
          color: Color(0xff7379BA)
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(),
          Column(
            children: [
 Container(
   padding: EdgeInsets.all(20),
   width: 150,
   height: 150,
   decoration: BoxDecoration(
     borderRadius: BorderRadius.circular(48.11),
     image: DecorationImage(image: AssetImage("assets/images/Logo (1).png"))
   ),
   // child: Center(child: Image.asset("assets/images/logo_text.png" ,)),

 ),
            ],
          ),
          Center(
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                  children: [
                    TextSpan(text: "Vindie Stream ", style: TextStyle(fontSize: 17,
                        fontWeight: FontWeight.bold, color: Colors.transparent,
                        fontFamily: 'Roboto'
                    ),
                    ),
                   
                  ]
              ),
            ),
          ),
        ],
      ),
    );
  }
}
