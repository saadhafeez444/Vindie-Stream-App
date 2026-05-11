import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'API Registration',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: const RegistrationPage(),
//     );
//   }
// }
//
// class RegistrationPage extends StatefulWidget {
//   const RegistrationPage({super.key});
//
//   @override
//   State<RegistrationPage> createState() => _RegistrationPageState();
// }
//
// class _RegistrationPageState extends State<RegistrationPage> {
//   // Controllers for the text fields
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _fullNameController = TextEditingController();
//   final TextEditingController _bioController = TextEditingController();
//   final TextEditingController _genderController = TextEditingController();
//
//   String _message = '';
//   bool _isLoading = false;
//
//   // The function to handle the API call
//   Future<void> _registerUser() async {
//     setState(() {
//       _isLoading = true;
//       _message = '';
//     });
//
//     // The API endpoint
//     const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/auth/register";
//
//     // Data to be sent in the request body
//     final Map<String, String> requestBody = {
//       "email": _emailController.text,
//       "password": _passwordController.text,
//       "fullName": _fullNameController.text,
//       "bio": _bioController.text,
//       "gender": _genderController.text,
//     };
//
//     try {
//       final http.Response response = await http.post(
//         Uri.parse(apiUrl),
//         headers: <String, String>{
//           'Content-Type': 'application/json; charset=UTF-8',
//         },
//         body: jsonEncode(requestBody),
//       );
//
//       // Check the status code of the response
//       if (response.statusCode == 201) {
//         setState(() {
//           _message = 'Registration successful! Status code: ${response.statusCode}';
//           // Clear text fields on success
//           _emailController.clear();
//           _passwordController.clear();
//           _fullNameController.clear();
//           _bioController.clear();
//           _genderController.clear();
//         });
//       } else {
//         // Handle other status codes (e.g., 400 for bad request)
//         final Map<String, dynamic> responseBody = jsonDecode(response.body);
//         setState(() {
//           _message = 'Registration failed. Status code: ${response.statusCode}. Error: ${responseBody['message']}';
//         });
//       }
//     } catch (e) {
//       // Handle network or other errors
//       setState(() {
//         _message = 'An error occurred: $e';
//       });
//     } finally {
//       setState(() {
//         _isLoading = false;
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('User Registration'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: <Widget>[
//               // Input fields for user data
//               TextField(
//                 controller: _emailController,
//                 decoration: const InputDecoration(labelText: 'Email'),
//                 keyboardType: TextInputType.emailAddress,
//               ),
//               const SizedBox(height: 12),
//               TextField(
//                 controller: _passwordController,
//                 decoration: const InputDecoration(labelText: 'Password'),
//                 obscureText: true,
//               ),
//               const SizedBox(height: 12),
//               TextField(
//                 controller: _fullNameController,
//                 decoration: const InputDecoration(labelText: 'Full Name'),
//               ),
//               const SizedBox(height: 12),
//               TextField(
//                 controller: _bioController,
//                 decoration: const InputDecoration(labelText: 'Bio'),
//               ),
//               const SizedBox(height: 12),
//               TextField(
//                 controller: _genderController,
//                 decoration: const InputDecoration(labelText: 'Gender'),
//               ),
//               const SizedBox(height: 24),
//               _isLoading
//                   ? const Center(child: CircularProgressIndicator())
//                   : ElevatedButton(
//                 onPressed: _registerUser,
//                 child: const Text('Register'),
//               ),
//               const SizedBox(height: 12),
//               // Display success or error message
//               Text(
//                 _message,
//                 style: TextStyle(
//                   color: _message.contains('successful') ? Colors.green : Colors.red,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'API Registration',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const RegistrationPage(),
    );
  }
}

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  // Controllers for the text fields
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  final TextEditingController _genderController = TextEditingController();

  String _message = '';
  bool _isLoading = false;

  // The function to handle the API call
  Future<void> _registerUser() async {
    setState(() {
      _isLoading = true;
      _message = '';
    });

    // The API endpoint
    const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/auth/register";

    // Data to be sent in the request body
    final Map<String, String> requestBody = {
      "email": _emailController.text,
      "password": _passwordController.text,
      "fullName": _fullNameController.text,
      "bio": _bioController.text,
      "gender": _genderController.text,
    };

    try {
      final http.Response response = await http.post(
        Uri.parse(apiUrl),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(requestBody),
      );

      // Check the status code of the response
      if (response.statusCode == 201) {
        setState(() {
          _message = 'Registration successful! Status code: ${response.statusCode}';
        });

        // Navigate to the LoginPage on successful registration
        if (context.mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LoginPage()),
          );
        }

      } else {
        // Handle other status codes (e.g., 400 for bad request)
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        setState(() {
          _message = 'Registration failed. Status code: ${response.statusCode}. Error: ${responseBody['message']}';
        });
      }
    } catch (e) {
      // Handle network or other errors
      setState(() {
        _message = 'An error occurred: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Registration'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Input fields for user data
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _passwordController,
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _fullNameController,
                decoration: const InputDecoration(labelText: 'Full Name'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _bioController,
                decoration: const InputDecoration(labelText: 'Bio'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _genderController,
                decoration: const InputDecoration(labelText: 'Gender'),
              ),
              const SizedBox(height: 24),
              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                onPressed: _registerUser,
                child: const Text('Register'),
              ),
              const SizedBox(height: 12),
              // Display success or error message
              Text(
                _message,
                style: TextStyle(
                  color: _message.contains('successful') ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Below is the LoginPage class from the previous conversation, included here for a complete, runnable example.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String _message = '';
  bool _isLoading = false;

  Future<void> _saveUserData(Map<String, dynamic> userData) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('userId', userData['_id']);
    await prefs.setString('token', userData['token']);
    await prefs.setString('refreshToken', userData['refreshToken']);
  }

  Future<void> _loginUser() async {
    setState(() {
      _isLoading = true;
      _message = '';
    });

    const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/auth/login";

    final Map<String, String> requestBody = {
      "email": _emailController.text,
      "password": _passwordController.text,
    };

    try {
      final http.Response response = await http.post(
        Uri.parse(apiUrl),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 201) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        final Map<String, dynamic> userData = responseBody['user'];

        await _saveUserData(userData);

        setState(() {
          _message = 'Login successful! Status code: ${response.statusCode}';
          _emailController.clear();
          _passwordController.clear();
        });

        final SharedPreferences prefs = await SharedPreferences.getInstance();
        print('Saved User ID: ${prefs.getString('userId')}');
        print('Saved Token: ${prefs.getString('token')}');
        print('Saved Refresh Token: ${prefs.getString('refreshToken')}');

      } else {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        setState(() {
          _message = 'Login failed. Status code: ${response.statusCode}. Error: ${responseBody['message']}';
        });
      }
    } catch (e) {
      setState(() {
        _message = 'An error occurred: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Login'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _passwordController,
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
              ),
              const SizedBox(height: 24),
              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                onPressed: _loginUser,
                child: const Text('Login'),
              ),
              const SizedBox(height: 12),
              Text(
                _message,
                style: TextStyle(
                  color: _message.contains('successful') ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

