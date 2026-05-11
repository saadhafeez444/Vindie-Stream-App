import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:loading_overlay/loading_overlay.dart';
import 'package:shared_preferences/shared_preferences.dart';



import '../../model/user_model_profile.dart';
import '../home_screen/home_screen.dart';
import '../navigation_bar_vindie/navigation_bar_vindie.dart';
import '../navigation_screen/navigation_screen.dart';
import '../sign_up/sign_up.dart';
import '../signin_with_google/signin_with_google.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({Key? key}) : super(key: key);

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String _message = '';
  bool _isLoading = false;
  bool _isObscured = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _saveUserData(Map<String, dynamic> userData) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('creatorId', userData['_id']);
    await prefs.setString('token', userData['token']);
    await prefs.setString('refreshToken', userData['refreshToken']);
  }

  Future<void> showErrorDialog(BuildContext context, String title, String message) async {
  return showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        content: Text(message),
        actions: [
          TextButton(
            child: const Text("OK"),
            onPressed: () => Navigator.of(context).pop(),
          )
        ],
      );
    },
  );
}

  Future<void> _showLoginSuccessDialog(String email) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // User must tap Next button to close
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 10,
          backgroundColor: Colors.white,
          title: const Icon(
            Icons.check_circle_outline,
            color: Colors.green,
            size: 60,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Text(
                'Welcome!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff2C2D54),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                email,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(dialogContext).pop(); // Dismiss the dialog
                  // Navigate to the next screen after dialog is closed
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const NavigationScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff7379BA),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text('Next'),
              ),
            ],
          ),
        );
      },
    );
  }
Future<void> _loginUser() async {
  setState(() {
    _isLoading = true;
    _message = '';
  });

  const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/auth/login";

  final Map<String, String> requestBody = {
    "email": _emailController.text.trim(),
    "password": _passwordController.text.trim(),
  };

  try {
    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(requestBody),
    );

    final Map<String, dynamic>? body =
        response.body.isNotEmpty ? jsonDecode(response.body) : null;

    if (response.statusCode == 201) {
      final userData = body?["user"];
      final String userEmail = userData["email"];

      await _saveUserData(userData);

      setState(() {
        _message = "Login successful!";
        _emailController.clear();
        _passwordController.clear();
      });

      _showLoginSuccessDialog(userEmail);
      return;
    }

    // ERROR HANDLING  --------------------------------------
    String errorMessage = "Login failed.";

    switch (response.statusCode) {
      case 400:
      case 401:
        errorMessage = body?["message"] ?? "Invalid email or password.";
        break;

      case 403:
        errorMessage = "Your account is restricted. Please contact support.";
        break;

      case 422:
        errorMessage = body?["message"] ?? "Invalid input data.";
        break;

      case 500:
      case 501:
      case 503:
        errorMessage = "Server error. Please try again later.";
        break;

      default:
        errorMessage = body?["message"] ?? "Unexpected error occurred.";
    }

    await showErrorDialog(context, "Login Error", errorMessage);

  } catch (e) {
    await showErrorDialog(
      context,
      "Network Error",
      "Unable to reach server.\n\nError: $e",
    );
  } finally {
    setState(() => _isLoading = false);
  }
}

  // Future<void> _loginUser() async {
  //   setState(() {
  //     _isLoading = true;
  //     _message = '';
  //   });

  //   const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/auth/login";

  //   final Map<String, String> requestBody = {
  //     "email": _emailController.text,
  //     "password": _passwordController.text,
  //   };

  //   try {
  //     final http.Response response = await http.post(
  //       Uri.parse(apiUrl),
  //       headers: <String, String>{
  //         'Content-Type': 'application/json; charset=UTF-8',
  //       },
  //       body: jsonEncode(requestBody),
  //     );

  //     if (response.statusCode == 201) {
  //       final Map<String, dynamic> responseBody = jsonDecode(response.body);
  //       final Map<String, dynamic> userData = responseBody['user'];
  //       final String userEmail = userData['email'];

  //       await _saveUserData(userData);

  //       setState(() {
  //         _message = 'Login successful! Status code: ${response.statusCode}';
  //         _emailController.clear();
  //         _passwordController.clear();
  //       });

  //       // Show the success dialog after a successful login
  //       _showLoginSuccessDialog(userEmail);
  //     } else {
  //       final Map<String, dynamic> responseBody = jsonDecode(response.body);
  //       setState(() {
  //         _message = 'Login failed. Status code: ${response.statusCode}. Error: ${responseBody['message']}';
  //       });
  //     }
  //   } catch (e) {
  //     setState(() {
  //       _message = 'An error occurred: $e';
  //     });
  //   } finally {
  //     setState(() {
  //       _isLoading = false;
  //     });
  //   }
  // }

void checkValues() {
  String email = _emailController.text.trim();
  String password = _passwordController.text.trim();

  if (email.isEmpty || password.isEmpty) {
    showErrorDialog(
      context,
      "Missing Fields",
      "Please fill all required fields to continue.",
    );
    return;
  }

  _loginUser();
}


  // void checkValues() {
  //   String email = _emailController.text.trim();
  //   String password = _passwordController.text.trim();

  //   if (email.isEmpty || password.isEmpty) {
  //     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please fill all required fields!")));
  //   } else {
  //     _loginUser();
  //   }
  // }


  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      // Use the correct _isLoading state variable
      isLoading: _isLoading,
      progressIndicator: const CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(Color(0xff6a11cb)),
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    height: 280,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("assets/signin_header.png"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const Positioned(
                    top: 100,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Text(
                        'Sign In',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    TextField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        labelText: "Email",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _passwordController,
                      obscureText: _isObscured, // Use the state variable
                      decoration: InputDecoration(
                        labelText: "Password",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        // Add a toggle icon
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isObscured ? Icons.visibility_off : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              _isObscured = !_isObscured;
                            });
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: checkValues,
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 0,
                        ).copyWith(
                          backgroundColor: MaterialStateProperty.all(Colors.transparent),
                          shadowColor: MaterialStateProperty.all(Colors.transparent),
                        ),
                        child: Ink(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xff6a11cb), Color(0xff2575fc)],
                              begin: Alignment.topLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: Colors.white, width: 1),
                          ),
                          child: Container(
                            alignment: Alignment.center,
                            height: 48,
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.lock_open, color: Colors.white),
                                SizedBox(width: 10),
                                Text(
                                  'Sign In',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        "Forgot your password?",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.blueAccent,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        elevation: 1,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) =>  HomePageDashboard()));
                      },
                      icon: Image.asset("assets/images/gi.png", height: 20, width: 20),
                      label: const Text("Google", style: TextStyle(color: Colors.black87)),
                    ),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        elevation: 1,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      onPressed: () {
                        checkValues();
                      },
                      icon: Image.asset("assets/images/emailimg.png", height: 20, width: 20),
                      label: const Text("Email", style: TextStyle(color: Colors.black87)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account?", style: TextStyle(fontSize: 14, color: Colors.black54)),
                  TextButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const SignUpPage()));
                    },
                    child: const Text(
                      "Sign up",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}