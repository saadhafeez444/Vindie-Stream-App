// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'dart:io';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:dropdown_search/dropdown_search.dart';
//
// class EditProfileScreen extends StatefulWidget {
//   @override
//   _EditProfileScreenState createState() => _EditProfileScreenState();
// }
//
// class _EditProfileScreenState extends State<EditProfileScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _nameController =
//   TextEditingController(text: "Favour Isechap Rimamchirika");
//   final TextEditingController _emailController =
//   TextEditingController(text: "Favourisechap47@gmail.com");
//   final TextEditingController _passwordController =
//   TextEditingController(text: "password123");
//
//   DateTime? _selectedDate;
//   String? _selectedCountry;
//   File? _profileImage;
//
//   List<Map<String, String>> countries = [];
//
//
//   @override
//   void initState() {
//     super.initState();
//     _fetchCountries();
//   }
//
//   Future<void> _fetchCountries() async {
//     final response =
//     await http.get(Uri.parse("https://restcountries.com/v3.1/all"));
//     if (response.statusCode == 200) {
//       List data = json.decode(response.body);
//       List<Map<String, String>> countryList = data.map((country) {
//         return {
//           "name": country["name"]["common"].toString(),
//           "flag": country["flags"]["png"].toString(),
//         };
//       }).toList();
//       setState(() {
//         countries = countryList;
//       });
//     }
//   }
//
//
//   Future<void> _pickImage() async {
//     final pickedFile =
//     await ImagePicker().pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       setState(() {
//         _profileImage = File(pickedFile.path);
//       });
//     }
//   }
//
//   Future<void> _selectDate(BuildContext context) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime(2005, 3, 7),
//       firstDate: DateTime(1900),
//       lastDate: DateTime.now(),
//     );
//     if (picked != null) {
//       setState(() {
//         _selectedDate = picked;
//       });
//     }
//   }
//
//   void _saveChanges() {
//     if (_formKey.currentState!.validate()) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Profile Updated Successfully!")),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Edit Profile"),
//         centerTitle: true,
//         leading: const Icon(Icons.arrow_back),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: SingleChildScrollView(
//           child: Form(
//             key: _formKey,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 GestureDetector(
//                   onTap: _pickImage,
//                   child: Stack(
//                     alignment: Alignment.bottomRight,
//                     children: [
//                       CircleAvatar(
//                         radius: 50,
//                         backgroundImage: _profileImage != null
//                             ? FileImage(_profileImage!)
//                             : const AssetImage("assets/default_avatar.png")
//                         as ImageProvider,
//                       ),
//                       const CircleAvatar(
//                         radius: 15,
//                         backgroundColor: Colors.white,
//                         child: Icon(Icons.edit, color: Colors.black),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 TextFormField(
//                   controller: _nameController,
//                   decoration: const InputDecoration(labelText: "Name"),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return "Name is required";
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 10),
//                 TextFormField(
//                   controller: _emailController,
//                   decoration: const InputDecoration(labelText: "Email"),
//                   keyboardType: TextInputType.emailAddress,
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return "Email is required";
//                     } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
//                       return "Enter a valid email";
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 10),
//                 TextFormField(
//                   controller: _passwordController,
//                   decoration: const InputDecoration(labelText: "Password"),
//                   obscureText: true,
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return "Password is required";
//                     } else if (value.length < 6) {
//                       return "Password must be at least 6 characters";
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 10),
//                 InkWell(
//                   onTap: () => _selectDate(context),
//                   child: InputDecorator(
//                     decoration: const InputDecoration(labelText: "Date of Birth"),
//                     child: Text(
//                       _selectedDate == null
//                           ? "Select Date"
//                           : "${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}",
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//
//                 SizedBox(
//                   width: double.infinity,
//                   child: countries.isEmpty
//                       ? const Center(child: CircularProgressIndicator())
//                       : Padding(
//                     padding: const EdgeInsets.all(0.0),
//                     child: DropdownButtonFormField<String>(
//                       value: _selectedCountry,
//                       decoration:
//                       const InputDecoration(labelText: "Country/Region"),
//                       items: countries.map((country) {
//                         return DropdownMenuItem<String>(
//                           value: country["name"],
//                           child: Row(
//                             children: [
//                               Image.network(
//                                 country["flag"]!,
//                                 width: 30,
//                                 height: 20,
//                                 errorBuilder: (context, error, stackTrace) {
//                                   return const Icon(Icons.flag);
//                                 },
//                               ),
//                               const SizedBox(width: 10),
//                               Text(country["name"]!),
//                             ],
//                           ),
//                         );
//                       }).toList(),
//                       onChanged: (String? newValue) {
//                         setState(() {
//                           _selectedCountry = newValue;
//                         });
//                       },
//                     ),
//                   ),
//
//
//
//                 ),
//
//
//
//                 const SizedBox(height: 20),
//                 SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: ElevatedButton(
//                     onPressed: _saveChanges,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.red,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                     ),
//                     child: const Text(
//                       "Save Changes",
//                       style: TextStyle(fontSize: 18, color: Colors.white),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
