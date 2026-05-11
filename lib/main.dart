import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:vindie_stream/views/api_screen_home_screen_videos/api_screen_home_screen_videos.dart';
import 'package:vindie_stream/views/books_api_screen/books_api_screen.dart';
import 'package:vindie_stream/views/movies_api_screen/movies_api_screen.dart';

import 'package:vindie_stream/views/register_api/register.dart';
import 'package:vindie_stream/views/series_api_screen/series_api_screen.dart';
import 'package:vindie_stream/views/splash_screen/splash_screen.dart';

import 'key_constants/key_constants.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Stripe.publishableKey = publishable_key;
  await Stripe.instance.applySettings();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
       home: SplashScreen(),
      // home: HomeScreenC(),

    );
  }
}

