import 'package:flutter/material.dart';

import '../../widgets/button_widget.dart';
import '../season_screen_one/season_screen_one.dart';
// class UploadSeriesDetailScreen extends StatefulWidget {
//   @override
//   _UploadSeriesDetailScreenState createState() => _UploadSeriesDetailScreenState();
// }
//
// class _UploadSeriesDetailScreenState extends State<UploadSeriesDetailScreen> {
//   final TextEditingController _castController = TextEditingController();
//   final TextEditingController _directorController = TextEditingController();
//   final TextEditingController _writerController = TextEditingController();
//   final TextEditingController _contentAdvisoryController = TextEditingController();
//   final TextEditingController _tagsController = TextEditingController();
//   final TextEditingController _languageController = TextEditingController();
//
//   List<String> _genres = ['Action', 'Comedy', 'Drama', 'Horror', 'Sci-Fi'];
//   List<String> _selectedGenres = [];
//   List<String> _languages = [];
//   String _contentRating = '';
//
//   @override
//   void dispose() {
//     _castController.dispose();
//     _directorController.dispose();
//     _writerController.dispose();
//     _contentAdvisoryController.dispose();
//     _tagsController.dispose();
//     _languageController.dispose();
//     super.dispose();
//   }
//
//   Widget _buildTextField(String label, TextEditingController controller) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//       child: TextField(
//         controller: controller,
//         decoration: InputDecoration(
//           labelText: label,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildGenreChips() {
//     return Container(
//       height: 60,
//       padding: EdgeInsets.symmetric(horizontal: 20),
//       child: ListView(
//         scrollDirection: Axis.horizontal,
//         children: _genres.map((genre) {
//           final isSelected = _selectedGenres.contains(genre);
//           return Padding(
//             padding: EdgeInsets.only(right: 10),
//             child: ChoiceChip(
//               label: Text(genre),
//               selected: isSelected,
//               onSelected: (selected) {
//                 setState(() {
//                   if (selected) {
//                     _selectedGenres.add(genre);
//                   } else {
//                     _selectedGenres.remove(genre);
//                   }
//                 });
//               },
//               selectedColor: Color(0xff7379BA),
//               backgroundColor: Colors.white,
//               checkmarkColor: Colors.transparent,
//               labelStyle: TextStyle(
//                 color: isSelected ? Colors.white : Colors.black,
//               ),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }
//
//   Widget _buildLanguageSection() {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("Languages" , style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,
//               color: Color(0xff2C2D54)),),
//           SizedBox(height: 10,),
//           Wrap(
//             spacing: 10,
//             children: _languages
//                 .map((lang) => Chip(
//               label: Text(lang),
//               onDeleted: () {
//                 setState(() {
//                   _languages.remove(lang);
//                 });
//               },
//             ))
//                 .toList(),
//           ),
//           SizedBox(height: 10,),
//           Row(
//             children: [
//               Expanded(
//                 child: TextField(
//                   controller: _languageController,
//                   decoration: InputDecoration(
//                     labelText: 'Add Language',
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                 ),
//               ),
//               IconButton(
//                 icon: Icon(Icons.add),
//                 onPressed: () {
//                   final lang = _languageController.text.trim();
//                   if (lang.isNotEmpty && !_languages.contains(lang)) {
//                     setState(() {
//                       _languages.add(lang);
//                       _languageController.clear();
//                     });
//                   }
//                 },
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildContentRating() {
//     final ratings = ['All Songs', '13+ (Teen)', '18+ (Adult)', 'R', 'NC-17'];
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.only(left: 10.0, right: 20.0, bottom: 4),
//             child: Text("Content Rating" , style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,
//                 color: Color(0xff2C2D54)),),
//           ),
//           const SizedBox(height: 10),
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Row(
//               children: ratings.map((rating) {
//                 return Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Radio<String>(
//                       value: rating,
//                       groupValue: _contentRating,
//                       onChanged: (value) {
//                         setState(() {
//                           _contentRating = value!;
//                         });
//                       },
//                     ),
//                     Text(rating),
//                     const SizedBox(width: 10),
//                   ],
//                 );
//               }).toList(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         title: Text('Series Details' , style: TextStyle(
//             fontSize: 22 , fontWeight: FontWeight.w700,
//             color: Colors.black
//         ),),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//               padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 4),
//               child: Text("Cast" , style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,
//                   color: Color(0xff2C2D54)),),
//             ),
//
//             _buildTextField('Cast', _castController),
//             Padding(
//               padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 4),
//               child: Text("Director Name" , style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,
//                   color: Color(0xff2C2D54)),),
//             ),
//             _buildTextField('Director Name', _directorController),
//             Padding(
//               padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 4),
//               child: Text("Writer Name" , style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,
//                   color: Color(0xff2C2D54)),),
//             ),
//             _buildTextField('Writer Name', _writerController),
//             Padding(
//               padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 4),
//               child: Text("Content Advisory" , style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,
//                   color: Color(0xff2C2D54)),),
//             ),
//             _buildTextField('Content Advisory', _contentAdvisoryController),
//             Padding(
//               padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 4),
//               child: Text("Tags" , style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,
//                   color: Color(0xff2C2D54)),),
//             ),
//             _buildTextField('Tags', _tagsController),
//
//             SizedBox(height: 10),
//             Padding(
//               padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 4),
//               child: Text("Select Genre" , style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,
//                   color: Color(0xff2C2D54)),),
//             ),
//             _buildGenreChips(),
//             SizedBox(height: 10),
//             _buildLanguageSection(),
//             SizedBox(height: 10),
//             _buildContentRating(),
//             SizedBox(height: 10),
//             Center(
//               child: Container(
//                   width: MediaQuery.of(context).size.width * 0.9,
//                   height: 61,
//                   child: ElevatedButton(onPressed: (){
//                     Navigator.push(context, MaterialPageRoute(builder: (context) => SeasonsScreenone()));
//                   }, child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text("Continue", style: TextStyle(color: Colors.white),),
//                     ],
//                   ),
//                     style: ElevatedButton.styleFrom(
//                         backgroundColor: Color(0xff7379BA),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(14)
//                         )
//                     ),
//                   )),
//             ),
//             SizedBox(height: 10),
//           ],
//         ),
//       ),
//     );
//   }
// }