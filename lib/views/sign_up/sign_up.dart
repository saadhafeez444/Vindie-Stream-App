import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:loading_overlay/loading_overlay.dart';
import '../../model/user_model_profile.dart';
import '../complete_profile/complete_profile.dart';
import '../complete_profile/dummy_complete_profile.dart';
import '../home_screen/home_screen.dart';
import '../log_in/log_in.dart';
import '../register_api/register.dart';
import '../signin_with_google/signin_with_google.dart';



class SignUpPage extends StatefulWidget {
  const SignUpPage({Key? key}) : super(key: key);

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();

  String? _selectedGender;
  String _message = '';
  bool _isLoading = false;
  bool _isObscured = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _fullNameController.dispose();
    _bioController.dispose();

    super.dispose();
  }


  Future<void> _showSuccessDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 10,
          backgroundColor: Colors.white,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Icon(
                Icons.check_circle_outline,
                color: Colors.green,
                size: 60,
              ),
              const SizedBox(height: 16),
              const Text(
                'Account Created Successfully!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff2C2D54),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  // Navigate to the SignInScreen after a successful registration
                  Navigator.of(dialogContext).pop(); // Dismiss the dialog
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const SignInScreen()),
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
                child: const Text('Go to Login'),
              ),
            ],
          ),
        );
      },
    );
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

Future<void> _registerUser() async {
  setState(() {
    _isLoading = true;
    _message = '';
  });

  const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/auth/register";

  final Map<String, String> requestBody = {
    "email": _emailController.text.trim(),
    "password": _passwordController.text.trim(),
    "fullName": _fullNameController.text.trim(),
    "bio": _bioController.text.trim(),
    "gender": _selectedGender!,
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
      _showSuccessDialog();
      return;
    }

    // ERROR HANDLING SECTION
    String errorMessage = "Registration failed.";

    switch (response.statusCode) {
      case 400:
      case 401:
      case 403:
        errorMessage = body?["message"] ?? "Invalid credentials.";
        break;

      case 422:
        errorMessage = body?["message"] ?? "Validation failed. Check your input.";
        break;

      case 500:
      case 501:
      case 503:
        errorMessage = "Server error. Please try again later.";
        break;

      default:
        errorMessage = body?["message"] ?? "Unexpected error occurred.";
    }

    await showErrorDialog(context, "Registration Error", errorMessage);

  } catch (e) {
    await showErrorDialog(
      context,
      "Network Error",
      "Unable to connect to the server.\n\nError: $e",
    );
  } finally {
    setState(() => _isLoading = false);
  }
}


  // Future<void> _registerUser() async {
  //   setState(() {
  //     _isLoading = true;
  //     _message = '';
  //   });
    
  //   const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/auth/register";

  //   final Map<String, String> requestBody = {
  //     "email": _emailController.text,
  //     "password": _passwordController.text,
  //     "fullName": _fullNameController.text,
  //     "bio": _bioController.text,
  //     "gender": _selectedGender!,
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
  //       setState(() {
  //         _message = 'Registration successful! Status code: ${response.statusCode}';
  //       });

       
  //       _showSuccessDialog();

  //     } else {
  //       final Map<String, dynamic> responseBody = jsonDecode(response.body);
  //       setState(() {
  //         _message = 'Registration failed. Status code: ${response.statusCode}. Error: ${responseBody['message']}';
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
  if (_emailController.text.isEmpty ||
      _passwordController.text.isEmpty ||
      _fullNameController.text.isEmpty ||
      _bioController.text.isEmpty ||
      _selectedGender == null) {

    showErrorDialog(
      context,
      "Missing Fields",
      "Please fill all required fields to continue.",
    );
    return;
  }

  _registerUser();
}



  // void checkValues() {
  //   if (_emailController.text.isEmpty ||
  //       _passwordController.text.isEmpty ||
  //       _fullNameController.text.isEmpty ||
  //       _bioController.text.isEmpty ||
  //       _selectedGender!.isEmpty) {
  //     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please fill all required fields!")));
  //   } else {
  //     _registerUser();
  //   }
  // }



  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      isLoading: _isLoading,
      progressIndicator: const CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(Color(0xff6a11cb)),
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Stack(
            children: [
              Column(
                children: [
                  Container(
                    height: 350,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                          colors: [
                            Color(0xff6a11cb),
                            Color(0xff2575fc),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.centerRight),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(25),
                        bottomRight: Radius.circular(25),
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          top: 120,
                          left: 0,
                          right: 0,
                          child: Center(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => const HomeScreen()));
                              },
                              child: const Text(
                                'Sign Up',
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(top: 200),
                child: Center(
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.85,
                    padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 25),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          spreadRadius: 5,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        TextField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            hintText: 'Email',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                            fillColor: Colors.grey[200],
                            filled: true,
                          ),
                        ),
                        const SizedBox(height: 15),
                        TextField(
                          controller: _passwordController,
                          obscureText: _isObscured,
                          decoration: InputDecoration(
                            hintText: 'Password',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                            fillColor: Colors.grey[200],
                            filled: true,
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
                        const SizedBox(height: 15),
                        TextField(
                          controller: _fullNameController,
                          decoration: InputDecoration(
                            hintText: 'Full Name',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                            fillColor: Colors.grey[200],
                            filled: true,
                          ),
                        ),
                        const SizedBox(height: 15),
                        TextField(
                          controller: _bioController,
                          decoration: InputDecoration(
                            hintText: 'Tell me about yourself',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                            fillColor: Colors.grey[200],
                            filled: true,
                          ),
                        ),
                        const SizedBox(height: 15),
                        DropdownButtonFormField<String>(

                          decoration: InputDecoration(
                            hintText: 'Gender',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                            fillColor: Colors.grey[200],
                            filled: true,
                          ),


                          value: _selectedGender,
                          onChanged: (String? newValue) {
                            setState(() {
                              _selectedGender = newValue;
                            });
                            // The 'newValue' here will be 'male', 'female', or 'other'
                            // You can use this value for your API call.
                          },

                          // The items displayed in the dropdown
                          items: [
                            // Mapping Display Text (Capitalized) to Backend Value (Lowercase)
                            DropdownMenuItem(
                              value: 'male',
                              child: Text('Male'),
                            ),
                            DropdownMenuItem(
                              value: 'female',
                              child: Text('Female'),
                            ),
                            DropdownMenuItem(
                              value: 'other',
                              child: Text('Other'),
                            ),
                          ],

                          selectedItemBuilder: (BuildContext context) {
                            return [
                              Text('Male'),
                              Text('Female'),
                              Text('Other'),
                            ].map<Widget>((item) {
                              
                              String displayText = '';
                              if (_selectedGender == 'male') {
                                displayText = 'Male';
                              } else if (_selectedGender == 'female') {
                                displayText = 'Female';
                              } else if (_selectedGender == 'other') {
                                displayText = 'Other';
                              }
                              return Text(
                                displayText,
                                style: TextStyle(
                                  
                                  color: Colors.black,
                                ),
                              );
                            }).toList();
                          },
                        ),
                        const SizedBox(height: 20),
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
                                      'Sign Up',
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
                        const SizedBox(height: 10),
                        const Text(
                          'By clicking this button, you agree with our',
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        const Text(
                          'Terms and Conditions',
                          style: TextStyle(
                            color: Color(0xFF5C88FF),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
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
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    elevation: 1,
                                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.push(context, MaterialPageRoute(builder: (context) => const SignInScreen()));
                                  },
                                  icon: Image.asset("assets/images/emailimg.png", height: 20, width: 20),
                                  label: const Text("Email", style: TextStyle(color: Colors.black87)),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 15),
                        GestureDetector(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const SignInScreen()));
                          },
                          child: RichText(
                            text: const TextSpan(
                              text: 'Already have an account? ',
                              style: TextStyle(color: Colors.grey, fontSize: 14),
                              children: [
                                TextSpan(
                                  text: 'Sign in',
                                  style: TextStyle(
                                    color: Color(0xFF5C88FF),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
