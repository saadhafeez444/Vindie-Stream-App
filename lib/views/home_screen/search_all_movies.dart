import 'dart:async';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../movies/detail_screen.dart';

class Movie {
  final String title;
  final String imageUrl;
  final String tag;
  final bool isNew;

  Movie({required this.title, required this.imageUrl, required this.tag, this.isNew = true});
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  PageController _pageController = PageController();

  List<Movie> trendingNow = [
    Movie(title: "It Ends With Me", imageUrl: "assets/images/emotional3.jpg", tag: "NEW EPISODE"),
    Movie(title: "One Day", imageUrl: "assets/images/emotional2.jpg", tag: "NEW EPISODE"),
    Movie(title: "Great Debaters", imageUrl: "assets/images/education2.webp", tag: "NEW SEASON"),
  ];

  List<Movie> mangas = [
    Movie(title: "Mushishi", imageUrl: "assets/images/manga1.webp", tag: "NEW EPISODE"),
    Movie(title: "Shuumatsu Touring", imageUrl: "assets/images/manga2.jpg", tag: "NEW EPISODE"),
  ];
  List<Movie> recommendedForYou = [
    Movie(title: "You Are My Love", imageUrl: "assets/images/roma5.jpg", tag: "NEW EPISODE"),
    Movie(title: "DCI Banks", imageUrl: "assets/images/crime1.jpg", tag: "NEW EPISODE"),
    Movie(title: "Unforgotten", imageUrl: "assets/images/crime2.jpg", tag: "NEW EPISODE"),
  ];

  bool isSearchingTrending = false;
  bool isSearchingMangas = false;

  TextEditingController searchTrendingController = TextEditingController();
  TextEditingController searchMangasController = TextEditingController();

  List<Movie> filteredTrending = [];
  List<Movie> filteredMangas = [];

  @override
  void initState() {
    super.initState();
    filteredTrending = List.from(trendingNow);
    filteredMangas = List.from(mangas);
  }

  void _filterTrending(String query) {
    setState(() {
      filteredTrending = trendingNow
          .where((movie) => movie.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  void _filterMangas(String query) {
    setState(() {
      filteredMangas = mangas
          .where((movie) => movie.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff6a11cb),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderSection(),
            const SizedBox(height: 20),
            _buildRecommendedList("Featured Content", recommendedForYou),
            _buildSearchableList(
              title: "Trending Now",
              isSearching: isSearchingTrending,
              searchController: searchTrendingController,
              onSearchToggle: () => setState(() {
                isSearchingTrending = !isSearchingTrending;
                if (!isSearchingTrending) {
                  searchTrendingController.clear();
                  _filterTrending("");
                }
              }),
              onSearchChanged: _filterTrending,
              movies: filteredTrending,
            ),
            const SizedBox(height: 20),
            _buildSearchableList(
              title: "Mangas",
              isSearching: isSearchingMangas,
              searchController: searchMangasController,
              onSearchToggle: () => setState(() {
                isSearchingMangas = !isSearchingMangas;
                if (!isSearchingMangas) {
                  searchMangasController.clear();
                  _filterMangas("");
                }
              }),
              onSearchChanged: _filterMangas,
              movies: filteredMangas,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchableList({
    required String title,
    required bool isSearching,
    required TextEditingController searchController,
    required VoidCallback onSearchToggle,
    required Function(String) onSearchChanged,
    required List<Movie> movies,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Expanded(
                child: AnimatedSwitcher(
                  duration: Duration(milliseconds: 300),
                  child: isSearching
                      ? TextField(
                    controller: searchController,
                    autofocus: true,
                    decoration: InputDecoration(
                      hintText: "Search $title...",
                      hintStyle: TextStyle(color: Colors.white60),
                      border: InputBorder.none,
                    ),
                    style: TextStyle(color: Colors.white),
                    onChanged: onSearchChanged,
                  )
                      : Text(
                    title,
                    key: ValueKey(title),
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
              IconButton(
                icon: Icon(isSearching ? Icons.close : Icons.search, color: Colors.white),
                onPressed: onSearchToggle,
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 204,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: movies.length,
            itemBuilder: (context, index) {
              return MovieCard(movie: movies[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildHeaderSection() {
    return Stack(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.25,
          width: double.infinity,
          child: PageView.builder(
            controller: _pageController,
            itemCount: 3,
            onPageChanged: (index) {
              setState(() {});
            },
            itemBuilder: (context, index) {
              return Image.asset(
                "assets/images/cover1.jpg",
                fit: BoxFit.fill,
                width: double.infinity,
              );
            },
          ),
        ),
        Positioned(
          bottom: 20,
          left: MediaQuery.of(context).size.width / 2 - 20,
          child: SmoothPageIndicator(
            controller: _pageController,
            count: 3,
            effect: const ExpandingDotsEffect(
              dotHeight: 8,
              dotWidth: 8,
              activeDotColor: Colors.white,
              dotColor: Colors.grey,
            ),
          ),
        ),
      ],
    );
  }
  Widget _buildRecommendedList(String title, List<Movie> movies) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 204,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: movies.length,
            itemBuilder: (context, index) {
              return RecommendedCard(movie: movies[index]);
            },
          ),
        ),
      ],
    );
  }

}

class MovieCard extends StatelessWidget {
  final Movie movie;

  const MovieCard({super.key, required this.movie});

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
        width: 130,
        margin: const EdgeInsets.only(left: 8, right: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(movie.imageUrl,
                  fit: BoxFit.fill, width: 130, height: 150),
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
          ],
        ),
      ),
    );
  }
}
class RecommendedCard extends StatelessWidget {
  final Movie movie;
  const RecommendedCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(img: movie.imageUrl,
            name: movie.title)));
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 0.31,
        margin: const EdgeInsets.only(left: 4, right: 4),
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
                  child: Image.asset(movie.imageUrl, fit: BoxFit.fill, width:
                  MediaQuery.of(context).size.width * 0.31, height: 150),
                ),
                if (movie.isNew)
                  Positioned(

                    top: 5,
                    left: 5,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        movie.tag,
                        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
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
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
              child: Row(
                children: const [
                  Icon(Icons.lock, color: Colors.yellow, size: 14),
                  SizedBox(width: 4),
                  Text(
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      "Free trial", style: TextStyle(color: Colors.white, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
