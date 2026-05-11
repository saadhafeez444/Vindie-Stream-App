import 'package:flutter/material.dart';


import '../../model/model_class.dart';
import '../home_screen/home_screen.dart';
import '../tv_shows/tv_shows.dart';
import 'detail_screen.dart';
import 'movies_widget.dart';
class MoviesScreen extends StatefulWidget {
  const MoviesScreen({super.key});

  @override
  State<MoviesScreen> createState() => _MoviesScreenState();
}

class _MoviesScreenState extends State<MoviesScreen> {
  int _selectedIndex = 0;
  List<Movie> movies = [
    Movie(title: "After", imageUrl: "assets/images/after.jpg", tag: "NEW SEASON"),
    Movie(title: "Devdas", imageUrl: "assets/images/devdas.jpg", tag: "NEW MOVIE"),
    Movie(title: "Fall in love", imageUrl: "assets/images/Fall in love.jpg", tag: "NEW EPISODE"),
    Movie(title: "Dharavi", imageUrl: "assets/images/dharavi.jpg", tag: "NEW SEASON"),
    Movie(title: "Devdas", imageUrl: "assets/images/devdas.jpg", tag: "NEW MOVIE"),
    Movie(title: "Tiger 3", imageUrl: "assets/images/tiger.jpg", tag: "NEW EPISODE"),
  ];

  List<Movie> emotionalMovies = [

    Movie(title: "Fall in love", imageUrl: "assets/images/Fall in love.jpg", tag: "NEW EPISODE"),
    Movie(title: "Bhoot", imageUrl: "assets/images/bhoot.jpg", tag: "NEW EPISODE"),
    Movie(title: "Dharavi", imageUrl: "assets/images/dharavi.jpg", tag: "NEW SEASON"),
    Movie(title: "Devdas", imageUrl: "assets/images/devdas.jpg", tag: "NEW MOVIE"),


    Movie(title: "After", imageUrl: "assets/images/after.jpg", tag: "NEW SEASON"),
    Movie(title: "Devdas", imageUrl: "assets/images/devdas.jpg", tag: "NEW MOVIE"),
  ];

  List<Movie> tvShows = [
    Movie(title: "Dharavi", imageUrl: "assets/images/dharavi.jpg", tag: "NEW SEASON"),
    Movie(title: "KGF", imageUrl: "assets/images/kgf.jpg", tag: "NEW MOVIE"),
    Movie(title: "Tiger 3", imageUrl: "assets/images/tiger.jpg", tag: "NEW EPISODE"),
    Movie(title: "After", imageUrl: "assets/images/after.jpg", tag: "NEW SEASON"),
    Movie(title: "Devdas", imageUrl: "assets/images/devdas.jpg", tag: "NEW MOVIE"),
    Movie(title: "Fall in love", imageUrl: "assets/images/Fall in love.jpg", tag: "NEW EPISODE"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff6a11cb),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: _selectedIndex == 0 ? Text(
          "Movies Screen",
          style: TextStyle(color: Colors.white),
        ) : Text(
          "TV Shows",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Color(0xff6a11cb),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Toggle Buttons
          Center(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12.0, 16.0, 12.0, 8.0),
              child: Container(
                width: double.infinity,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    double screenWidth = constraints.maxWidth;
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox(height: 20, width: 5),
                        _buildTabButton("Movies", 0, screenWidth),
                        _buildTabButton("TV Shows", 1, screenWidth),
                        const SizedBox(height: 20, width: 5),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          Expanded(
            child: _selectedIndex == 0 ? _buildMoviesList() : TvShows(),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton(String title, int index, double screenWidth) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.08,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: _selectedIndex == index ? Color(0xff6a11cb) : Colors.transparent,
          borderRadius: BorderRadius.circular(25),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            title,
            style: TextStyle(
              color: _selectedIndex == index ? Colors.white : Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: screenWidth * 0.035,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMoviesList() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildCategorySection('Romance movies'),
          _buildHorizontalMovieList(),
          _buildCategorySection('Action and adventure movies'),
          _emotionalMoviesList(),
          _buildCategorySection('Horror movies'),
          _educationMoviesList(),
          _buildCategorySection('Fantasy movies'),
          _buildHorizontalMovieList(),
          _buildCategorySection('Emotional movies'),
          _buildHorizontalMovieList(),
          _buildCategorySection('Educational movies'),
          _buildHorizontalMovieList(),
          _buildCategorySection('Religious movies'),
          _buildHorizontalMovieList(),
          SizedBox(height: 7),
        ],
      ),
    );
  }

  Widget _buildCategorySection(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 9),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(title, style: TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.w600)),
          IconButton(onPressed: () {}, icon: Icon(Icons.arrow_forward, color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildHorizontalMovieList() {
    return SizedBox(
      height: 204,
      child: ListView.builder(
        itemCount: movies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(moviesClass: movies[index]);
        },
      ),
    );
  }

  Widget _emotionalMoviesList() {
    return SizedBox(
      height: 204,
      child: ListView.builder(
        itemCount: movies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(moviesClass: tvShows[index]);
        },
      ),
    );
  }


  Widget _educationMoviesList() {
    return SizedBox(
      height: 204,
      child: ListView.builder(
        itemCount: emotionalMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(moviesClass: emotionalMovies[index]);
        },
      ),
    );
  }
}



