import 'dart:convert';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';
import 'package:http/http.dart' as http;
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../widgets/action_button.dart';
import '../../widgets/watch_list.dart';
import '../graphic_novels/graphic_novel_pdf.dart';
import '../onboarding_screen/onboarding_screen.dart';
import '../shorts_screen/shorts_screen.dart' hide CustomActionButton;

List<Book> bookListFromJson(String str) => List<Book>.from(json.decode(str)["data"].map((x) => Book.fromJson(x)));

String bookListToJson(List<Book> data) => json.encode({"data": List<dynamic>.from(data.map((x) => x.toJson()))});

class Book {
  String id;
  String title;
  String description;
  String bookPoster;
  String bookUrl;
  String creator;
  List<BookDetail> bookDetails;
  DateTime createdAt;
  DateTime updatedAt;

  Book({
    required this.id,
    required this.title,
    required this.description,
    required this.bookPoster,
    required this.bookUrl,
    required this.creator,
    required this.bookDetails,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Book.fromJson(Map<String, dynamic> json) => Book(
    id: json["_id"],
    title: json["title"],
    description: json["description"],
    bookPoster: json["bookPoster"],
    bookUrl: json["bookUrl"],
    creator: json["creator"],
    bookDetails: List<BookDetail>.from(json["bookDetails"].map((x) => BookDetail.fromJson(x))),
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "description": description,
    "bookPoster": bookPoster,
    "bookUrl": bookUrl,
    "creator": creator,
    "bookDetails": List<dynamic>.from(bookDetails.map((x) => x.toJson())),
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
  };
}

class BookDetail {
  String cast;
  String writerName;
  String contentAdvisory;
  List<String> tags;
  List<String> genre;
  List<dynamic> languages;
  String contentRating;

  BookDetail({
    required this.cast,
    required this.writerName,
    required this.contentAdvisory,
    required this.tags,
    required this.genre,
    required this.languages,
    required this.contentRating,
  });

  factory BookDetail.fromJson(Map<String, dynamic> json) => BookDetail(
    cast: json["cast"],
    writerName: json["writerName"],
    contentAdvisory: json["contentAdvisory"],
    tags: List<String>.from(json["tags"].map((x) => x)),
    genre: List<String>.from(json["genre"].map((x) => x)),
    languages: List<dynamic>.from(json["languages"].map((x) => x)),
    contentRating: json["contentRating"],
  );

  Map<String, dynamic> toJson() => {
    "cast": cast,
    "writerName": writerName,
    "contentAdvisory": contentAdvisory,
    "tags": List<dynamic>.from(tags.map((x) => x)),
    "genre": List<dynamic>.from(genre.map((x) => x)),
    "languages": List<dynamic>.from(languages.map((x) => x)),
    "contentRating": contentRating,
  };
}



class ApiService {
  static const String booksApiUrl = 'https://backend-vindie-stream.onrender.com/api/v1/books/all-books';

  Future<List<Book>> fetchBooks() async {
    try {
      final response = await http.get(Uri.parse(booksApiUrl));

      if (response.statusCode == 201) {
        return bookListFromJson(response.body);
      } else {
        throw Exception('Failed to load books. Status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to connect to the books API: $e');
    }
  }
}



// class BooksScreen extends StatefulWidget {
//   const BooksScreen({Key? key}) : super(key: key);
//
//   @override
//   State<BooksScreen> createState() => _BooksScreenState();
// }
//
// class _BooksScreenState extends State<BooksScreen> {
//   final ApiService _apiService = ApiService();
//   late Future<List<Book>> _booksFuture;
//   List<Book> _allBooks = [];
//   List<Book> _foundBooks = [];
//   final TextEditingController _searchController = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     _booksFuture = _apiService.fetchBooks();
//   }
//
//   // This function filters the book list based on the search query.
//   void _runFilter(String enteredKeyword) {
//     List<Book> results = [];
//     if (enteredKeyword.isEmpty) {
//       results = _allBooks;
//     } else {
//       results = _allBooks
//           .where((book) =>
//           book.title.toLowerCase().contains(enteredKeyword.toLowerCase()))
//           .toList();
//     }
//     setState(() {
//       _foundBooks = results;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       // appBar: AppBar(
//       //   title: const Text('Books', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
//       //   backgroundColor: Colors.black,
//       //   elevation: 0,
//       //   centerTitle: true,
//       // ),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(12.0),
//           child: Column(
//             children: [
//               TextField(
//                 controller: _searchController,
//                 onChanged: (value) => _runFilter(value),
//                 style: const TextStyle(color: Colors.white),
//                 decoration: InputDecoration(
//                   filled: true,
//                   fillColor: Color(0xffF7F8FA),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(25.0),
//                     borderSide: BorderSide.none,
//                   ),
//                   hintText: 'Search for a book...',
//                   hintStyle: TextStyle(color: Colors.grey[500]),
//                   prefixIcon: const Icon(Icons.search, color: Colors.grey),
//                 ),
//               ),
//               const SizedBox(height: 15),
//               Expanded(
//                 child: FutureBuilder<List<Book>>(
//                   future: _booksFuture,
//                   builder: (context, snapshot) {
//                     if (snapshot.connectionState == ConnectionState.waiting) {
//                       return const Center(child: CircularProgressIndicator(color: Colors.red));
//                     } else if (snapshot.hasError) {
//                       return Center(child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.red)));
//                     } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//                       return const Center(child: Text('No books available.', style: TextStyle(color: Colors.white)));
//                     } else {
//                       if (_allBooks.isEmpty) {
//                         _allBooks = snapshot.data!;
//                         _foundBooks = _allBooks;
//                       }
//                       return _foundBooks.isEmpty
//                           ? const Center(
//                         child: Text(
//                           'No books found.',
//                           style: TextStyle(color: Colors.black, fontSize: 18),
//                         ),
//                       )
//                           : GridView.builder(
//                         itemCount: _foundBooks.length,
//                         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 2,
//                           crossAxisSpacing: 10.0,
//                           mainAxisSpacing: 10.0,
//                           childAspectRatio: 0.65,
//                         ),
//                         itemBuilder: (context, index) {
//                           final book = _foundBooks[index];
//                           return GestureDetector(
//                             onTap: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => ContentDetailBookInfoScreen(book: book),
//                                 ),
//                               );
//                             },
//                             child: Card(
//                               color: Color(0xffF7F8FA),
//                               elevation: 5,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(15.0),
//                               ),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                                 children: [
//                                   Expanded(
//                                     child: ClipRRect(
//                                       borderRadius: const BorderRadius.vertical(top: Radius.circular(15.0)),
//                                       child: book.bookPoster.isNotEmpty
//                                           ? Image.network(
//                                         book.bookPoster,
//                                         fit: BoxFit.fill,
//                                         errorBuilder: (context, error, stackTrace) =>
//                                         const Center(child: Icon(Icons.book, color: Colors.grey, size: 50)),
//                                       )
//                                           : const Center(child: Icon(Icons.book, color: Colors.grey, size: 50)),
//                                     ),
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.all(8.0),
//                                     child: Text(
//                                       book.title,
//                                       textAlign: TextAlign.center,
//                                       maxLines: 2,
//                                       overflow: TextOverflow.ellipsis,
//                                       style: const TextStyle(
//                                         color: Colors.black,
//                                         fontWeight: FontWeight.bold,
//                                         fontSize: 16,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           );
//                         },
//                       );
//                     }
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
class BooksScreen extends StatefulWidget {
  const BooksScreen({Key? key}) : super(key: key);

  @override
  State<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends State<BooksScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<Book>> _booksFuture;
  List<Book> _allBooks = [];
  List<Book> _foundBooks = [];
  final TextEditingController _searchController = TextEditingController();

  // final List<String> _categoryTitles = [
  //   'Top 50 Fiction Books',
  //   'Top 50 Non-Fiction Books',
  //   'Top 50 Fantasy Books',
  //   'Top 50 Science Fiction Books',
  //   'Top 50 Romance Books',
  //   'Top 50 Mystery Books',
  //   'Top 50 Thriller Books',
  //   'Top 50 Horror Books',
  //   'Top 50 Historical Books',
  //   'Top 50 Biography Books',
  //   'Top 50 Self-Help Books',
  //   'Top 50 Poetry Books',
  //   'Top 50 Adventure Books',
  //   'Top 50 Children’s Books',
  //   'Top 50 Young Adult Books',
  //
  // ];
  final Map<String, List<String>> _bookCategories = {

    'Top 50 Fiction Books': ['Fiction',],
    'Top 50 Non-Fiction Books': ['Non-Fiction'],
    'Top 50 Fantasy Books': ['Fantasy'],
    'Top 50 Science Fiction Books': ['Science Fiction'],
    'Top 50 Romance Books': ['Romance'],
    'Top 50 Mystery Books': ['Mystery'],
    'Top 50 Thriller Books': ['Thriller'],
    'Top 50 Horror Books': ['Horror'],
    'Top 50 Historical Books': ['Historical'],
    'Top 50 Biography Books': ['Biography'],
    'Top 50 Self-Help Books': ['Poetry'],
    'Top 50 Poetry Books': ['Adventure'],
    'Top 50 Adventure Books': ['Children'],
    'Top 50 Young Adult Books': ['Young Adult'],
  };

  @override
  void initState() {
    super.initState();
    _booksFuture = _apiService.fetchBooks().then((booksList) {
      _allBooks = booksList;
      _foundBooks = _allBooks;
      return booksList;
    });
  }

  void _runFilter(String enteredKeyword) {
    List<Book> results = [];
    if (enteredKeyword.isEmpty) {
      results = _allBooks;
    } else {
      results = _allBooks
          .where((book) =>
          book.title.toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
    }
    setState(() {
      _foundBooks = results;
    });
  }

  // List<Book> _getCategoryBooks(int count) {
  //   _allBooks.shuffle(Random());
  //   return _allBooks.take(count).toList();
  // }

  List<Book> _getCategoryBooks(List<String> keywords) {
    final filteredBooks = _allBooks.where((book) {
      // Check both genre and tags for the keywords
      bool matchesGenre = book.bookDetails.any((detail) =>
          detail.genre.any((g) =>
              keywords.any((k) => g.toLowerCase().contains(k.toLowerCase()))));
      bool matchesTags = book.bookDetails.any((detail) =>
          detail.tags.any((t) =>
              keywords.any((k) => t.toLowerCase().contains(k.toLowerCase()))));
      return matchesGenre || matchesTags;
    }).toList();

    filteredBooks.shuffle(Random());
    return filteredBooks.take(50).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              const SizedBox(height: 10),
              TextField(
                controller: _searchController,
                onChanged: (value) => _runFilter(value),
                style: const TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25.0),
                    borderSide: BorderSide.none,
                  ),
                  hintText: 'Search for a book...',
                  hintStyle: TextStyle(color: Colors.grey[500]),
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                ),
              ),
              const SizedBox(height: 15),
              Expanded(
                child: FutureBuilder<List<Book>>(
                  future: _booksFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator(color: Colors.red));
                    } else if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.red)));
                    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return const Center(child: Text('No Novels available.', style: TextStyle(color: Colors.black)));
                    } else {
                      if (_searchController.text.isNotEmpty) {
                        return _foundBooks.isEmpty
                            ? const Center(
                          child: Text(
                            'No Novels found.',
                            style: TextStyle(color: Colors.black, fontSize: 18),
                          ),
                        )
                            : GridView.builder(
                          itemCount: _foundBooks.length,
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10.0,
                            mainAxisSpacing: 10.0,
                            childAspectRatio: 0.65,
                          ),
                          itemBuilder: (context, index) {
                            final book = _foundBooks[index];
                            return BookCard(book: book);
                          },
                        );
                      } else
                      // {
                      //   return SingleChildScrollView(
                      //     child: Column(
                      //       crossAxisAlignment: CrossAxisAlignment.start,
                      //       children: _categoryTitles.map((categoryTitle) {
                      //         final categoryBooks = _getCategoryBooks(15);
                      //         return BookCategorySection(
                      //           title: categoryTitle,
                      //           books: categoryBooks,
                      //         );
                      //       }).toList(),
                      //     ),
                      //   );
                      // }
                          {
                        return SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: _bookCategories.keys.map((categoryTitle) {
                              final categoryBooks = _getCategoryBooks(_bookCategories[categoryTitle]!);
                              return BookCategorySection(
                                title: categoryTitle,
                                books: categoryBooks,
                              );
                            }).toList(),

                          ),
                        );
                      }
                    }
                  },
                ),
              ),
              SizedBox(height: 60,),
            ],
          ),
        ),
      ),
    );
  }
}

// Reusable widgets for the UI
class BookCategorySection extends StatelessWidget {
  final String title;
  final List<Book> books;

  const BookCategorySection({
    Key? key,
    required this.title,
    required this.books,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (books.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 250,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              return Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: BookCard(book: book),
              );
            },
          ),
        ),
      ],
    );
  }
}

class BookCard extends StatelessWidget {
  final Book book;

  const BookCard({Key? key, required this.book}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ContentDetailBookInfoScreen(book: book),
          ),
        );
      },
      child: Container(
        width: 150,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15.0),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(15.0)),
              child: book.bookPoster.isNotEmpty
                  ? Image.network(
                book.bookPoster,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                const Center(child: Icon(Icons.book, color: Colors.grey, size: 50)),
              )
                  : const Center(child: Icon(Icons.book, color: Colors.grey, size: 50)),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                book.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ContentDetailBookInfoScreen extends StatefulWidget {
  final Book book;

  const ContentDetailBookInfoScreen({Key? key, required this.book}) : super(key: key);

  @override
  _ContentDetailBookInfoScreenState createState() => _ContentDetailBookInfoScreenState();
}

class _ContentDetailBookInfoScreenState extends State<ContentDetailBookInfoScreen> {
  int selectedTabIndex = 0;
  bool isSubscribed = false;
  String _message = '';

  @override
  void initState() {
    super.initState();
    _loadSubscriptionStatus();
  }

  Future<void> _loadSubscriptionStatus() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      // Use the creator ID from the book model for a more robust check
      isSubscribed = prefs.getBool(widget.book.creator) ?? false;
    });
  }

  Future<void> _toggleSubscription() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isSubscribed = !isSubscribed;
      prefs.setBool(widget.book.creator, isSubscribed);
    });
  }

  Future<void> sharePDF() async {
    try {
      await Share.shareUri(Uri.parse(widget.book.bookUrl));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to share PDF: $e')),

      );
    }
  }

  Widget _buildTabContent() {
    switch (selectedTabIndex) {
      case 0:
        final bookDetail = widget.book.bookDetails.isNotEmpty ? widget.book.bookDetails.first : null;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ListTile(
                title: Text("Title", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                subtitle: Text(widget.book.title),
              ),
              SizedBox(height: 10),
              ListTile(
                title: Text("Description", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                subtitle: Text(widget.book.description),
              ),
              const SizedBox(height: 10),
              if (bookDetail != null) ...[
                ListTile(
                  title: const Text('Cast', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                  subtitle: Text(bookDetail.cast),
                ),
                const SizedBox(height: 10),
                ListTile(
                  title: const Text('Writer', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                  subtitle: Text(bookDetail.writerName),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Genres', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: _buildChoiceChips(bookDetail.genre),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Tags', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: _buildChoiceChips(bookDetail.tags),
                ),
              ],
            ],
          ),
        );

      case 1:
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 8.0, bottom: 8),
                child: Text(
                  'Book Preview',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff2C2D54),
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                height: 180,
                decoration: BoxDecoration(
                  color: Color(0xffEBEBF5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: PDF().cachedFromUrl(
                    widget.book.bookUrl,
                    placeholder: (progress) => Center(child: Text('$progress %')),
                    errorWidget: (error) => Center(child: Text(error.toString())),
                  ),
                ),
              ),
            ],
          ),
        );

      default:
        return Container();
    }
  }

  Widget _buildChoiceChips(List<String> options) {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.start,
        spacing: 8.0,
        children: options
            .map((option) => ChoiceChip(
          backgroundColor: Color(0xffE3E4F1),
          label: Text(option),
          selected: false,
          onSelected: (_) {},
        ))
            .toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          widget.book.title,
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.share, color: Colors.black),
            onPressed: sharePDF,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 300,
              width: double.infinity,
              child: PDF().cachedFromUrl(
                widget.book.bookUrl,
                placeholder: (progress) => Center(child: Text('$progress %')),
                errorWidget: (error) => Center(child: Text(error.toString())),
              ),
            ),
            SizedBox(height: 10),
            Center(
              child: CustomActionButton(
                text: "Read Now",
                width: MediaQuery.of(context).size.width * 0.91,
                iconAssetPath: 'assets/images/book_icon.png',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PdfViewerScreen(bookUrl: widget.book.bookUrl),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 15),
            buildToggleButtons(),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SpecificChannelPage(
                        creatorId: widget.book.creator,
                      ),
                    ),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image.asset('assets/images/Logo2.png', height: 50, width: 50),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Vindie Stream'),
                            const SizedBox(height: 3),
                            const Text('965K'),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        CustomActionButton(
                          text: isSubscribed ? 'Subscribed' : 'Subscribe',
                          onPressed: _toggleSubscription,
                          width: MediaQuery.of(context).size.width * 0.33,
                          backgroundColor: isSubscribed ? Color(0xff7379BA) : Colors.red,
                          height: 50,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            if (_message.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  _message,
                  style: TextStyle(
                    color: _message.contains('success') ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            const SizedBox(height: 10),
            // Center(
            //   child: Padding(
            //     padding: const EdgeInsets.symmetric(horizontal: 8.0),
            //     child:
            //     WatchlistActions(
            //       movie: widget.series,
            //     ),
            //   ),
            // ),
            const SizedBox(height: 10),
            _buildTabContent(),
            const SizedBox(height: 7),
          ],
        ),
      ),
    );
  }

  Widget buildToggleButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: List.generate(2, (index) {
            final isSelected = selectedTabIndex == index;
            final iconPaths = [
              "assets/images/info-circle.png",
              "assets/images/book_toggle.png",
            ];
            final labels = ["Info", "Book"];

            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectedTabIndex = index;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xffEBEBF5) : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(iconPaths[index], width: 24, height: 24),
                      const SizedBox(height: 5),
                      Text(
                        labels[index],
                        style: TextStyle(
                          color: isSelected ? Colors.black : Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class PdfViewerScreen extends StatelessWidget {
  final String bookUrl;

  const PdfViewerScreen({Key? key, required this.bookUrl}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book'),
      ),
      body:  PDF().cachedFromUrl(bookUrl),
    );
  }
}

