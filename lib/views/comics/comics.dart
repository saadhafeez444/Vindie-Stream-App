import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../model/book_model_class.dart';
import '../../model/movies_model_class.dart';
import '../welcome_screen/movie_details.dart';

// class Comics extends StatefulWidget {
//
//   final List<Movie> movies;
//   final String title;
//
//
//
//   Comics({super.key,  required this.movies ,
//     required this.title
//   });
//
//   @override
//   State<Comics> createState() => _ComicsState();
// }
//
// class _ComicsState extends State<Comics> {
//
//
//   TextEditingController _searchController = TextEditingController();
//   List<Movie> _filteredMovies = [];
//
//   @override
//   void initState() {
//     super.initState();
//     _filteredMovies = widget.movies;
//   }
//
//   void _filterBooks(String query) {
//     setState(() {
//       _filteredMovies = widget.movies
//           .where((book) => book.title.toLowerCase().contains(query.toLowerCase()))
//           .toList();
//     });
//   }
//
//   String extractYoutubeId(String url) {
//     RegExp regExp = RegExp(
//       r'^.*(?:(?:youtu\.be\/|v\/|vi\/|u\/\w\/|embed\/)|(?:(?:watch)?\?v(?:i)?=|\&v(?:i)?=))([^#\&\?]*).*',
//       caseSensitive: false,
//     );
//     Match? match = regExp.firstMatch(url);
//     return match != null && match.group(1) != null ? match.group(1)! : url;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//  backgroundColor: Colors.white,
//       body: Column(
//         children: [
//
//
//           Expanded(
//             child: ListView.builder(
//               padding: const EdgeInsets.all(8),
//               itemCount: _filteredMovies.length,
//               itemBuilder: (context, index) {
//                 final movie = _filteredMovies[index];
//                 return Container(
//                   margin: const EdgeInsets.only(bottom: 12),
//                   decoration: BoxDecoration(
//                     color: const Color(0xffEBEBF5),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Material(
//                     color: Colors.transparent,
//                     child: InkWell(
//                       borderRadius: BorderRadius.circular(10),
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => MovieDetailScreen(
//                               movie: movie,
//                             ),
//                           ),
//                         );
//                       },
//                       child: Padding(
//                         padding: const EdgeInsets.all(12),
//                         child: Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Container(
//                               width: 180,
//                               height: 120,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(8),
//                                 image: DecorationImage(
//                                   image: NetworkImage(
//                                     'https://img.youtube.com/vi/${extractYoutubeId(movie.youtubeVideoId)}/0.jpg',
//                                   ),
//                                   fit: BoxFit.fill,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(width: 16),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     movie.title,
//                                     maxLines: 1,
//                                     overflow: TextOverflow.ellipsis,
//                                     style: const TextStyle(
//                                       fontSize: 18,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 8),
//                                   Text(
//                                     'Dir: ${movie.director}',
//                                     maxLines: 1,
//                                     overflow: TextOverflow.ellipsis,
//                                     style: TextStyle(
//                                       fontSize: 14,
//                                       color: Colors.grey[700],
//                                     ),
//                                   ),
//                                   Text(
//                                     'Writer: ${movie.writer}',
//                                     maxLines: 1,
//                                     overflow: TextOverflow.ellipsis,
//                                     style: TextStyle(
//                                       fontSize: 14,
//                                       color: Colors.grey[700],
//                                     ),
//                                   ),
//                                   Text(
//                                     'Languages: ${movie.languages.join(', ')}',
//                                     maxLines: 1,
//                                     overflow: TextOverflow.ellipsis,
//                                     style: TextStyle(
//                                       fontSize: 14,
//                                       color: Colors.grey[700],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


class ComicBooksScreen extends StatelessWidget {
  final List<Book> comicBooks;

  const ComicBooksScreen({Key? key, required this.comicBooks}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: comicBooks.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        padding: const EdgeInsets.only(left: 12,right: 12, top: 10, bottom: 75),
        itemCount: comicBooks.length,
        itemBuilder: (context, index) {
          final book = comicBooks[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: const Color(0xffE3E4F1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 110,
                  height: 150,
                  margin: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: AssetImage(book.bookImg),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 12, top: 12, bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          book.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          book.introduction,
                          style: const TextStyle(fontSize: 13, color: Colors.black87),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.orange, size: 18),
                            const SizedBox(width: 4),
                            Text(book.imdbRating,
                                style: const TextStyle(fontWeight: FontWeight.w600)),
                            const Spacer(),
                            Text(book.duration,
                                style: const TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
