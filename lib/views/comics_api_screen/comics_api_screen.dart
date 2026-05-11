import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:vindie_stream/views/books_api_screen/books_api_screen.dart';


class ComicsScreen extends StatefulWidget {
  const ComicsScreen({Key? key}) : super(key: key);

  @override
  State<ComicsScreen> createState() => _ComicsScreenState();
}

class _ComicsScreenState extends State<ComicsScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<Book>> _booksFuture;
  List<Book> _allBooks = [];
  List<Book> _foundBooks = [];
  final TextEditingController _searchController = TextEditingController();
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
                      return const Center(child: Text('No Comics available.', style: TextStyle(color: Colors.black)));
                    } else {
                      if (_searchController.text.isNotEmpty) {
                        return _foundBooks.isEmpty
                            ? const Center(
                          child: Text(
                            'No Comics found.',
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

