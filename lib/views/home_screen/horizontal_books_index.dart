
import 'package:flutter/material.dart';

import '../movies/detail_screen.dart';


class HorizontalBooksIndex extends StatefulWidget {
  final String listName;
  final List<Movie> list;

  const HorizontalBooksIndex({super.key, required this.listName, required this.list});

  @override
  State<HorizontalBooksIndex> createState() => _HorizontalBooksIndexState();
}

class _HorizontalBooksIndexState extends State<HorizontalBooksIndex> {
  TextEditingController _searchController = TextEditingController();
  List<Movie> _filteredBooks = [];

  @override
  void initState() {
    super.initState();
    _filteredBooks = widget.list;
  }

  void _filterBooks(String query) {
    setState(() {
      _filteredBooks = widget.list
          .where((book) => book.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff6a11cb),
      appBar: AppBar(
        centerTitle: true,
        title: Column(
          children: [
            Text(
              widget.listName,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            ),

          ],
        ),
        backgroundColor: const Color(0xff6a11cb),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: _filterBooks,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      contentPadding:
                      EdgeInsets.symmetric(horizontal: 9, vertical: 14),
                      prefixIcon: Icon(
                        Icons.search,
                        size: 20,
                        color: Colors.grey,
                      ),
                      hintText: 'Search books...',
                      hintStyle: TextStyle(color: Colors.grey)),
                ),
              ),
            ),

            Center(
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: List.generate(_filteredBooks.length, (index) => _shortCard(index)),
              ),
            ),
            SizedBox(height: 7),
          ],
        ),
      ),
    );
  }

  Widget _shortCard(int index) {
    Movie short = _filteredBooks[index];
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              img: _filteredBooks[index].imageUrl,
              name: _filteredBooks[index].title,
            ),
          ),
        );
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 0.46,
        padding: EdgeInsets.symmetric(vertical: 7, horizontal: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(_filteredBooks[index].imageUrl, fit: BoxFit.fill, width: MediaQuery.of(context).size.width * 0.46, height: 193),
                ),

              ],
            ),
            const SizedBox(height: 5),
            Text(
              _filteredBooks[index].title,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 3),
            Text(
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              _filteredBooks[index].tag,
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
          ],
        ),
      ),
    );
  }
}
