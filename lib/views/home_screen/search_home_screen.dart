
import 'package:flutter/material.dart';

import '../movies/detail_screen.dart';

class Movie {
  final String title;
  final String imageUrl;
  final String tag;
  final bool isNew;

  Movie({required this.title, required this.imageUrl, required this.tag, this.isNew = true});
}

class HomeScreenSearching extends StatefulWidget {
  const HomeScreenSearching({super.key});

  @override
  State<HomeScreenSearching> createState() => _HomeScreenSearchingState();
}

class _HomeScreenSearchingState extends State<HomeScreenSearching> {
  List<Movie> trendingNow = [
    Movie(title: "It Ends With Me", imageUrl: "assets/images/emotional3.jpg", tag: "NEW EPISODE"),
    Movie(title: "One Day", imageUrl: "assets/images/emotional2.jpg", tag: "NEW EPISODE"),
    Movie(title: "Great Debaters", imageUrl: "assets/images/education2.webp", tag: "NEW SEASON"),
    Movie(title: "The House Under The Clock", imageUrl: "assets/images/horror2.webp", tag: "NEW MOVIE"),
    Movie(title: "Legacies", imageUrl: "assets/images/fantasy5.jpg", tag: "NEW MOVIE"),
  ];

  bool isSearching = false;
  TextEditingController searchController = TextEditingController();
  List<Movie> filteredMovies = [];

  @override
  void initState() {
    super.initState();
    filteredMovies = trendingNow;
  }

  void _filterMovies(String query) {
    setState(() {
      filteredMovies = trendingNow
          .where((movie) => movie.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff6a11cb),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTrendingList("Trending Now"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTrendingList(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              /// "Trending Now" always starts from the left side
              Expanded(
                child: AnimatedSwitcher(
                  duration: Duration(milliseconds: 300),
                  child: isSearching
                      ? TextField(
                    controller: searchController,
                    autofocus: true,
                    decoration: InputDecoration(
                      hintText: "Search movies...",
                      hintStyle: TextStyle(color: Colors.white),
                      border: InputBorder.none,
                    ),
                    style: TextStyle(color: Colors.white),
                    onChanged: _filterMovies,
                  )
                      : Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      title,
                      key: ValueKey("title"),
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                ),
              ),
              /// Search Icon on the right side
              // IconButton(
              //   icon: Icon(isSearching ? Icons.close : Icons.search, color: Colors.white),
              //   onPressed: () {
              //     setState(() {
              //       isSearching = !isSearching;
              //       if (!isSearching) {
              //         searchController.clear();
              //         _filterMovies("");
              //       }
              //     });
              //   },
              // ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 204,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: filteredMovies.length,
            itemBuilder: (context, index) {
              return TrendingCard(movie: filteredMovies[index]);
            },
          ),
        ),
      ],
    );
  }
}

class TrendingCard extends StatelessWidget {
  final Movie movie;

  const TrendingCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    DetailScreen(img: movie.imageUrl, name: movie.title)));
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 0.46,
        margin: const EdgeInsets.only(left: 8, right: 8),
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
                  child: Image.asset(movie.imageUrl,
                      fit: BoxFit.fill,
                      width: MediaQuery.of(context).size.width * 0.46,
                      height: 150),
                ),
                if (movie.isNew)
                  Positioned(
                    top: 5,
                    left: 5,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        movie.tag,
                        style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                movie.title,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                movie.tag,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),

          ],
        ),
      ),
    );
  }
}
