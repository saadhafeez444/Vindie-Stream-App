// import 'package:flutter/material.dart';
//
// import '../../model/movies_model_class.dart';
// import '../welcome_screen/movie_details.dart';
//
// class MovieTabGridView extends StatefulWidget {
//   final Map<String, List<Movie>> movieCategoryMap;
//   final bool isSearching;
//   final List<Movie> searchResults;
//
//   const MovieTabGridView({
//     Key? key,
//     required this.movieCategoryMap,
//     required this.isSearching,
//     required this.searchResults,
//   }) : super(key: key);
//
//   @override
//   State<MovieTabGridView> createState() => _MovieTabGridViewState();
// }
//
// class _MovieTabGridViewState extends State<MovieTabGridView> with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//   late List<String> categories;
//
//   @override
//   void initState() {
//     super.initState();
//
//     categories = widget.movieCategoryMap.keys.toList();
//     _tabController = TabController(length: categories.length, vsync: this);
//   }
//
//   String? _extractVideoId(String? url) {
//     if (url == null) return null;
//     final uri = Uri.tryParse(url);
//     if (uri == null) return null;
//     return uri.queryParameters['v'] ?? url.split('/').last;
//   }
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     final selectedCategory = categories[_tabController.index];
//     final movieList = widget.isSearching
//         ? widget.searchResults
//         : widget.movieCategoryMap[selectedCategory]!;
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//
//         Center(
//           child: Container(
//             width: double.infinity,
//             child: TabBar(
//               controller: _tabController,
//
//               isScrollable: true,
//               indicatorColor: Color(0xff7379BA),
//               labelColor: Color(0xff7379BA),
//               unselectedLabelColor: Colors.grey,
//               onTap: (_) {
//                 setState(() {});
//               },
//               tabs: categories.map((category) => Tab(text: category)).toList(),
//             ),
//           ),
//         ),
//
//
//         const SizedBox(height: 12),
//         Center(
//           child: Container(
//             width: MediaQuery.of(context).size.width * 0.91,
//             child: GridView.builder(
//               physics: const NeverScrollableScrollPhysics(),
//               shrinkWrap: true,
//               itemCount: movieList.length,
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 3,
//                 crossAxisSpacing: 8,
//                 mainAxisSpacing: 8,
//                 childAspectRatio: 0.70,
//               ),
//               itemBuilder: (context, index) {
//                 final movie = movieList[index];
//                 final videoId = _extractVideoId(movie.youtubeVideoId) ?? '';
//
//                 return Stack(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => MovieDetailScreen(movie: movie),
//                           ),
//                         );
//                       },
//                       child: ClipRRect(
//                         borderRadius: BorderRadius.circular(8),
//                         child: Image.network(
//                           'https://img.youtube.com/vi/$videoId/0.jpg',
//                           width: double.infinity,
//                           height: double.infinity,
//                           fit: BoxFit.fill,
//                           errorBuilder: (context, error, stackTrace) {
//                             return Container(
//                               color: Colors.grey[300],
//                               child: const Icon(Icons.error),
//                             );
//                           },
//                         ),
//                       ),
//                     ),
//                   ],
//                 );
//               },
//             ),
//           ),
//         ),
//         SizedBox(height: 8,),
//       ],
//     );
//   }
// }
