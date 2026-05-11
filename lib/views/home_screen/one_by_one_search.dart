
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../graphic_novels/detail_screen_graphic_novel.dart';
import '../mangas_screen/mangas_list_screen.dart';
import '../movies/detail_screen.dart';
import '../movies/dramas_widget.dart';
import '../movies/movies_screen.dart';
import '../movies/movies_widget.dart';
import '../reels_screen/reels_screens.dart';
import '../upload_video/upload_video.dart';
import 'horizontal_books_index.dart';

class HomeScreenSearching extends StatefulWidget {
  const HomeScreenSearching({super.key});

  @override
  State<HomeScreenSearching> createState() => _HomeScreenSearchingState();
}

class CategoryData {
  List<Movie> original;
  List<Movie> filtered;
  TextEditingController controller;
  bool isSearching;
  Widget Function(Movie) cardBuilder;
  double listHeight;

  CategoryData({
    required this.original,
    required this.filtered,
    required this.controller,
    required this.cardBuilder,
    this.isSearching = false,
    this.listHeight = 204,
  });
}

class _HomeScreenSearchingState extends State<HomeScreenSearching> {
  final PageController _pageController = PageController();
  bool _isGlobalSearching = false;
  TextEditingController _globalSearchController = TextEditingController();
  List<Movie> _globalSearchResults = [];
  void _toggleGlobalSearch() {
    setState(() {
      _isGlobalSearching = !_isGlobalSearching;
      if (!_isGlobalSearching) {
        _globalSearchController.clear();
        _globalSearchResults.clear();
      }
    });
  }
  void _performGlobalSearch(String query) {
    setState(() {
      if (query.isEmpty) {
        _globalSearchResults.clear();
      } else {
        List<Movie> allMovies = _getAllMovies();
        _globalSearchResults = allMovies
            .where((movie) =>
            movie.title.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  List<Movie> _getAllMovies() {
    List<Movie> allMovies = [];
    allMovies.addAll(movies);
    allMovies.addAll(horrorMovies);
    allMovies.addAll(romanticMovies);
    allMovies.addAll(actionMovies);
    allMovies.addAll(fantasyMovies);
    allMovies.addAll(emotionalMovies);
    allMovies.addAll(educationMovies);
    allMovies.addAll(religiousMovies);
    allMovies.addAll(historicalDramas);
    allMovies.addAll(crimeDramas);
    allMovies.addAll(romanticDramas);
    allMovies.addAll(featuredContent);
    allMovies.addAll(trendingNow);
    allMovies.addAll(shorts);
    allMovies.addAll(tvShows);
    allMovies.addAll(recommendedForYou);
    allMovies.addAll(mangas);
    allMovies.addAll(graphicNovels);
    allMovies.addAll(comics);
    return allMovies;
  }
  int _currentIndex = 0;
  int _selectedIndex = 0;
  final Map<String, CategoryData> _categories = {};

  final List<String> banners = [
    "assets/images/cover1.jpg",
    "assets/images/cover3.jpg",
    "assets/images/poster2.jpg",
  ];
  List<Movie> movies = [
    Movie(
        title: "After", imageUrl: "assets/images/after.jpg", tag: "NEW SEASON"),
    Movie(title: "Devdas",
        imageUrl: "assets/images/devdas.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "Fall in love",
        imageUrl: "assets/images/Fall in love.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Dharavi",
        imageUrl: "assets/images/dharavi.jpg",
        tag: "NEW SEASON"),
    Movie(title: "Devdas",
        imageUrl: "assets/images/devdas.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "Tiger 3",
        imageUrl: "assets/images/tiger.jpg",
        tag: "NEW EPISODE"),
  ];
  List<Movie> horrorMovies = [

    Movie(title: "Hooked Up",
        imageUrl: "assets/images/horror1.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Bhoot",
        imageUrl: "assets/images/bhoot.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "The House Under The Clock",
        imageUrl: "assets/images/horror2.webp",
        tag: "NEW SEASON"),
    Movie(title: "The Dark",
        imageUrl: "assets/images/horror3.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "The People Under The Stairs",
        imageUrl: "assets/images/horror4.jpg",
        tag: "NEW MOVIE"),
  ];
  List<Movie> romanticMovies = [

    Movie(title: "The Lover",
        imageUrl: "assets/images/roma1.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Me Before You",
        imageUrl: "assets/images/mebeforeyou.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Follow Our Heart",
        imageUrl: "assets/images/roma3.jpg",
        tag: "NEW SEASON"),
    Movie(title: "Lovely By Surprise",
        imageUrl: "assets/images/roma4.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "You Are My Love",
        imageUrl: "assets/images/roma5.jpg",
        tag: "NEW MOVIE"),
  ];
  List<Movie> actionMovies = [

    Movie(title: "Pendekar Awang",
        imageUrl: "assets/images/action1.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Die Alone",
        imageUrl: "assets/images/action2.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Murder Company",
        imageUrl: "assets/images/action3.jpg",
        tag: "NEW SEASON"),
    Movie(title: "Brave Heart",
        imageUrl: "assets/images/action4.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "The Crew",
        imageUrl: "assets/images/action5.webp",
        tag: "NEW MOVIE"),
  ];
  List<Movie> fantasyMovies = [

    Movie(title: "Enchanted",
        imageUrl: "assets/images/fantasy1.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Song Of The Sea",
        imageUrl: "assets/images/fantasy2.webp",
        tag: "NEW EPISODE"),
    Movie(title: "High Lander",
        imageUrl: "assets/images/fantasy3.jpg",
        tag: "NEW SEASON"),
    Movie(title: "The Magic Flute",
        imageUrl: "assets/images/fantasy4.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "Legacies",
        imageUrl: "assets/images/fantasy5.jpg",
        tag: "NEW MOVIE"),

    Movie(title: "Enchanted",
        imageUrl: "assets/images/fantasy1.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Song Of The Sea",
        imageUrl: "assets/images/fantasy2.webp",
        tag: "NEW EPISODE"),
    Movie(title: "High Lander",
        imageUrl: "assets/images/fantasy3.jpg",
        tag: "NEW SEASON"),
    Movie(title: "The Magic Flute",
        imageUrl: "assets/images/fantasy4.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "Legacies",
        imageUrl: "assets/images/fantasy5.jpg",
        tag: "NEW MOVIE"),
  ];
  List<Movie> emotionalMovies = [

    Movie(title: "Love Happens",
        imageUrl: "assets/images/emotional1.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "One Day",
        imageUrl: "assets/images/emotional2.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "It Ends With Us",
        imageUrl: "assets/images/emotional3.jpg",
        tag: "NEW SEASON"),
    Movie(title: "The Magic Flute",
        imageUrl: "assets/images/fantasy4.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "6 Balloons",
        imageUrl: "assets/images/emotional5.avif",
        tag: "NEW MOVIE"),


    Movie(title: "Love Happens",
        imageUrl: "assets/images/emotional1.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "One Day",
        imageUrl: "assets/images/emotional2.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "It Ends With Us",
        imageUrl: "assets/images/emotional3.jpg",
        tag: "NEW SEASON"),
    Movie(title: "The Magic Flute",
        imageUrl: "assets/images/fantasy4.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "6 Balloons",
        imageUrl: "assets/images/emotional5.avif",
        tag: "NEW MOVIE"),


  ];
  List<Movie> educationMovies = [

    Movie(title: "General Education",
        imageUrl: "assets/images/education1.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Great Debaters",
        imageUrl: "assets/images/education2.webp",
        tag: "NEW EPISODE"),
    Movie(title: "School Life",
        imageUrl: "assets/images/education3.webp",
        tag: "NEW SEASON"),
    Movie(title: "All Together Now",
        imageUrl: "assets/images/education4.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "Bad Education",
        imageUrl: "assets/images/education5.jpg",
        tag: "NEW MOVIE"),

    Movie(title: "General Education",
        imageUrl: "assets/images/education1.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Great Debaters",
        imageUrl: "assets/images/education2.webp",
        tag: "NEW EPISODE"),
    Movie(title: "School Life",
        imageUrl: "assets/images/education3.webp",
        tag: "NEW SEASON"),
    Movie(title: "All Together Now",
        imageUrl: "assets/images/education4.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "Bad Education",
        imageUrl: "assets/images/education5.jpg",
        tag: "NEW MOVIE"),


  ];
  List<Movie> religiousMovies = [

    Movie(title: "A Question Of Faith",
        imageUrl: "assets/images/rel1.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Nothing Without God",
        imageUrl: "assets/images/rel2.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "One Last Prayer",
        imageUrl: "assets/images/rel3.jpg",
        tag: "NEW SEASON"),
    Movie(title: "Heaven Is For Real",
        imageUrl: "assets/images/rel4.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "Miracles From Heaven",
        imageUrl: "assets/images/rel5.jpg",
        tag: "NEW MOVIE"),

    Movie(title: "A Question Of Faith",
        imageUrl: "assets/images/rel1.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Nothing Without God",
        imageUrl: "assets/images/rel2.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "One Last Prayer",
        imageUrl: "assets/images/rel3.jpg",
        tag: "NEW SEASON"),
    Movie(title: "Heaven Is For Real",
        imageUrl: "assets/images/rel4.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "Miracles From Heaven",
        imageUrl: "assets/images/rel5.jpg",
        tag: "NEW MOVIE"),


  ];
  List<Movie> historicalDramas = [

    Movie(title: "Sanditon",
        imageUrl: "assets/images/historical1.webp",
        tag: "NEW EPISODE"),
    Movie(title: "Emperior Of Paris",
        imageUrl: "assets/images/his2.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "The Revenant",
        imageUrl: "assets/images/his3.avif",
        tag: "NEW SEASON"),
    Movie(
        title: "Hansan", imageUrl: "assets/images/his4.webp", tag: "NEW MOVIE"),
    Movie(title: "Train To Bosan",
        imageUrl: "assets/images/his5.jpg",
        tag: "NEW MOVIE"),

    Movie(title: "Sanditon",
        imageUrl: "assets/images/historical1.webp",
        tag: "NEW EPISODE"),
    Movie(title: "Emperior Of Paris",
        imageUrl: "assets/images/his2.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "The Revenant",
        imageUrl: "assets/images/his3.avif",
        tag: "NEW SEASON"),
    Movie(
        title: "Hansan", imageUrl: "assets/images/his4.webp", tag: "NEW MOVIE"),
    Movie(title: "Train To Bosan",
        imageUrl: "assets/images/his5.jpg",
        tag: "NEW MOVIE"),


  ];
  List<Movie> crimeDramas = [

    Movie(title: "DCI Banks",
        imageUrl: "assets/images/crime1.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Unforgotten",
        imageUrl: "assets/images/crime2.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Bodyguard",
        imageUrl: "assets/images/crime3.jpg",
        tag: "NEW SEASON"),
    Movie(title: "True Detective",
        imageUrl: "assets/images/crime4.avif",
        tag: "NEW MOVIE"),
    Movie(title: "Criminal Minds",
        imageUrl: "assets/images/crime5.jpg",
        tag: "NEW MOVIE"),

    Movie(title: "DCI Banks",
        imageUrl: "assets/images/crime1.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Unforgotten",
        imageUrl: "assets/images/crime2.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Bodyguard",
        imageUrl: "assets/images/crime3.jpg",
        tag: "NEW SEASON"),
    Movie(title: "True Detective",
        imageUrl: "assets/images/crime4.avif",
        tag: "NEW MOVIE"),
    Movie(title: "Criminal Minds",
        imageUrl: "assets/images/crime5.jpg",
        tag: "NEW MOVIE"),


  ];
  List<Movie> romanticDramas = [


    Movie(title: "Stay With Me",
        imageUrl: "assets/images/rom1.webp",
        tag: "NEW EPISODE"),
    Movie(title: "Story About You And Me",
        imageUrl: "assets/images/rom3.webp",
        tag: "NEW SEASON"),
    Movie(title: "Love Of My Life",
        imageUrl: "assets/images/rom4.webp",
        tag: "NEW MOVIE"),
    Movie(title: "Siteling Home",
        imageUrl: "assets/images/rom5.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "The Next Best Thing",
        imageUrl: "assets/images/rom1.jpg",
        tag: "NEW EPISODE"),


    Movie(title: "The Next Best Thing",
        imageUrl: "assets/images/rom1.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Stay With Me",
        imageUrl: "assets/images/rom1.webp",
        tag: "NEW EPISODE"),
    Movie(title: "Story About You And Me",
        imageUrl: "assets/images/rom3.webp",
        tag: "NEW SEASON"),
    Movie(title: "Love Of My Life",
        imageUrl: "assets/images/rom4.webp",
        tag: "NEW MOVIE"),
    Movie(title: "Siteling Home",
        imageUrl: "assets/images/rom5.jpg",
        tag: "NEW MOVIE"),


  ];
  List<Movie> featuredContent = [

    Movie(title: "After",
        imageUrl: "assets/images/after.jpg",
        tag: "NEW EPISODE"),

    Movie(title: "Follow Our Heart",
        imageUrl: "assets/images/mebeforeyou.jpg",
        tag: "NEW SEASON"),
    Movie(title: "The House Under The Clock",
        imageUrl: "assets/images/horror2.webp",
        tag: "NEW MOVIE"),
    Movie(title: "Legacies",
        imageUrl: "assets/images/fantasy5.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "You Are My Love",
        imageUrl: "assets/images/roma5.jpg",
        tag: "NEW EPISODE"),


    Movie(title: "After",
        imageUrl: "assets/images/after.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "You Are My Love",
        imageUrl: "assets/images/roma5.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Follow Our Heart",
        imageUrl: "assets/images/mebeforeyou.jpg",
        tag: "NEW SEASON"),
    Movie(title: "The House Under The Clock",
        imageUrl: "assets/images/horror2.webp",
        tag: "NEW MOVIE"),
    Movie(title: "Legacies",
        imageUrl: "assets/images/fantasy5.jpg",
        tag: "NEW MOVIE"),


  ];
  List<Movie> trendingNow = [

    Movie(title: "It Ends With Me",
        imageUrl: "assets/images/emotional3.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "One Day",
        imageUrl: "assets/images/emotional2.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Great Debaters",
        imageUrl: "assets/images/education2.webp",
        tag: "NEW SEASON"),
    Movie(title: "The House Under The Clock",
        imageUrl: "assets/images/horror2.webp",
        tag: "NEW MOVIE"),
    Movie(title: "Legacies",
        imageUrl: "assets/images/fantasy5.jpg",
        tag: "NEW MOVIE"),


    Movie(title: "It Ends With Me",
        imageUrl: "assets/images/emotional3.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "One Day",
        imageUrl: "assets/images/emotional2.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Great Debaters",
        imageUrl: "assets/images/education2.webp",
        tag: "NEW SEASON"),
    Movie(title: "The House Under The Clock",
        imageUrl: "assets/images/horror2.webp",
        tag: "NEW MOVIE"),
    Movie(title: "Legacies",
        imageUrl: "assets/images/fantasy5.jpg",
        tag: "NEW MOVIE"),


  ];
  List<Movie> shorts = [

    Movie(title: "Blade Runner",
        imageUrl: "assets/images/shorts1.webp",
        tag: "NEW EPISODE"),
    Movie(title: "Miracles From Heaven",
        imageUrl: "assets/images/rel5.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Bad Education",
        imageUrl: "assets/images/education5.jpg",
        tag: "NEW SEASON"),
    Movie(title: "All Together Now",
        imageUrl: "assets/images/education4.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "Legacies",
        imageUrl: "assets/images/fantasy5.jpg",
        tag: "NEW MOVIE"),


    Movie(title: "It Ends With Me",
        imageUrl: "assets/images/emotional3.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "One Day",
        imageUrl: "assets/images/emotional2.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Great Debaters",
        imageUrl: "assets/images/education2.webp",
        tag: "NEW SEASON"),
    Movie(title: "The House Under The Clock",
        imageUrl: "assets/images/horror2.webp",
        tag: "NEW MOVIE"),
    Movie(title: "Legacies",
        imageUrl: "assets/images/fantasy5.jpg",
        tag: "NEW MOVIE"),
  ];
  List<Movie> comics = [

    Movie(title: "Blade Runner",
        imageUrl: "assets/images/shorts1.webp",
        tag: "NEW EPISODE"),
    Movie(title: "Miracles From Heaven",
        imageUrl: "assets/images/rel5.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Bad Education",
        imageUrl: "assets/images/education5.jpg",
        tag: "NEW SEASON"),
    Movie(title: "All Together Now",
        imageUrl: "assets/images/education4.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "Legacies",
        imageUrl: "assets/images/fantasy5.jpg",
        tag: "NEW MOVIE"),


    Movie(title: "It Ends With Me",
        imageUrl: "assets/images/emotional3.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "One Day",
        imageUrl: "assets/images/emotional2.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Great Debaters",
        imageUrl: "assets/images/education2.webp",
        tag: "NEW SEASON"),
    Movie(title: "The House Under The Clock",
        imageUrl: "assets/images/horror2.webp",
        tag: "NEW MOVIE"),
    Movie(title: "Legacies",
        imageUrl: "assets/images/fantasy5.jpg",
        tag: "NEW MOVIE"),
  ];
  List<Movie> tvShows = [
    Movie(title: "The Gems Of Ruby Hills",
        imageUrl: "assets/images/tv1.webp",
        tag: "NEW SEASON"),
    Movie(title: "Relive The Iconic Love Story",
        imageUrl: "assets/images/tv2.webp",
        tag: "NEW MOVIE"),
    Movie(title: "The Equilize",
        imageUrl: "assets/images/tv3.avif",
        tag: "NEW EPISODE"),
    Movie(title: "Sleepless",
        imageUrl: "assets/images/tv4.avif",
        tag: "NEW SEASON"),
    Movie(title: "Welcome To Sudden Death",
        imageUrl: "assets/images/tv5.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "Bodyguard",
        imageUrl: "assets/images/crime3.jpg",
        tag: "NEW SEASON"),
    Movie(title: "True Detective",
        imageUrl: "assets/images/crime4.avif",
        tag: "NEW MOVIE"),
    Movie(title: "Criminal Minds",
        imageUrl: "assets/images/crime5.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "One Last Prayer",
        imageUrl: "assets/images/rel3.jpg",
        tag: "NEW SEASON"),
    Movie(title: "Heaven Is For Real",
        imageUrl: "assets/images/rel4.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "Miracles From Heaven",
        imageUrl: "assets/images/rel5.jpg",
        tag: "NEW MOVIE"),
  ];
  List<Movie> recommendedForYou = [
    Movie(title: "You Are My Love",
        imageUrl: "assets/images/roma5.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "DCI Banks",
        imageUrl: "assets/images/crime1.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Unforgotten",
        imageUrl: "assets/images/crime2.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "Bodyguard",
        imageUrl: "assets/images/crime3.jpg",
        tag: "NEW SEASON"),
    Movie(title: "True Detective",
        imageUrl: "assets/images/crime4.avif",
        tag: "NEW MOVIE"),
    Movie(title: "Criminal Minds",
        imageUrl: "assets/images/crime5.jpg",
        tag: "NEW MOVIE"),

    Movie(title: "Stay With Me",
        imageUrl: "assets/images/rom1.webp",
        tag: "NEW EPISODE"),
    Movie(title: "Story About You And Me",
        imageUrl: "assets/images/rom3.webp",
        tag: "NEW SEASON"),
    Movie(title: "Love Of My Life",
        imageUrl: "assets/images/rom4.webp",
        tag: "NEW MOVIE"),
    Movie(title: "Siteling Home",
        imageUrl: "assets/images/rom5.jpg",
        tag: "NEW MOVIE"),
  ];
  List<Movie> mangas = [
    Movie(
        title: "Mushishi' Creator Yuki Urushibara Launches New Man In the Forests of West",
        imageUrl: "assets/images/manga1.webp", tag: "NEW EPISODE"),
    Movie(title: "Manga 'Shuumatsu Touring' Gets TV",
        imageUrl: "assets/images/manga2.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "ADAPTS MANGA",
        imageUrl: "assets/images/manga3.jpg",
        tag: "NEW EPISODE"),
    Movie(title: "SERIES END",
        imageUrl: "assets/images/manga4.jpg",
        tag: "NEW SEASON"),
    Movie(title: "LIGHT NOVELS",
        imageUrl: "assets/images/mangas.jpg",
        tag: "NEW MOVIE"),
    Movie(title: "Criminal Minds",
        imageUrl: "assets/images/manga5.jpg",
        tag: "NEW MOVIE"),

    Movie(title: "Stay With Me",
        imageUrl: "assets/images/rom1.webp",
        tag: "NEW EPISODE"),
    Movie(title: "Story About You And Me",
        imageUrl: "assets/images/rom3.webp",
        tag: "NEW SEASON"),
    Movie(title: "Love Of My Life",
        imageUrl: "assets/images/rom4.webp",
        tag: "NEW MOVIE"),
    Movie(title: "Siteling Home",
        imageUrl: "assets/images/rom5.jpg",
        tag: "NEW MOVIE"),
  ];
  List<Movie> graphicNovels = [
    Movie(title: "Amulet",
        imageUrl: "assets/images/amulet.jpeg", tag: "NEW EPISODE"),
    Movie(title: "Artemis Fowl And The Opal Deception",
        imageUrl: "assets/images/artemis.jpeg",
        tag: "NEW EPISODE"),
    Movie(title: "Secret Of The Shadow Beasts",
        imageUrl: "assets/images/beast.jpeg",
        tag: "NEW EPISODE"),
    Movie(title: "Forgotten Five - Dangerous Allies",
        imageUrl: "assets/images/forgotten_five.jpeg",
        tag: "NEW SEASON"),
    Movie(title: "Misfit Magic School",
        imageUrl: "assets/images/misfit_magic.jpeg",
        tag: "NEW MOVIE"),
    Movie(title: "The Fallen Hero",
        imageUrl: "assets/images/fallen.jpeg",
        tag: "NEW MOVIE"),

    Movie(title: "The Dragon Warrior",
        imageUrl: "assets/images/dragon_warrior.jpeg",
        tag: "NEW EPISODE"),
    Movie(title: "Artemis Fowl And The Atlantis Complex",
        imageUrl: "assets/images/artemis_fowl.jpeg",
        tag: "NEW SEASON"),
    Movie(title: "Case Closed",
        imageUrl: "assets/images/case.jpeg",
        tag: "NEW MOVIE"),
    Movie(title: "The Selkie Of San Francisco",
        imageUrl: "assets/images/franchico.jpeg",
        tag: "NEW MOVIE"),
  ];
  @override
  void initState() {
    super.initState();
    // Initialize categories
    _categories.addAll({
      'Featured Content': CategoryData(
        original: featuredContent,
        filtered: List.from(featuredContent),
        controller: TextEditingController(),
        cardBuilder: (movie) => MovieCard(movie: movie),
      ),
      'Trending Now': CategoryData(
        original: trendingNow,
        filtered: List.from(trendingNow),
        controller: TextEditingController(),
        cardBuilder: (movie) => TrendingCard(movie: movie),
      ),
      'Shorts': CategoryData(
        original: shorts,
        filtered: List.from(shorts),
        controller: TextEditingController(),
        cardBuilder: (movie) => ShortsCard(movie: movie),
        listHeight: 250,
      ),
      'TV Shows': CategoryData(
        original: tvShows,
        filtered: List.from(tvShows),
        controller: TextEditingController(),
        cardBuilder: (movie) => TVCard(movie: movie),
        listHeight: 147,
      ),
      'Recommended For You': CategoryData(
        original: recommendedForYou,
        filtered: List.from(recommendedForYou),
        controller: TextEditingController(),
        cardBuilder: (movie) => RecommendedCard(movie: movie),
      ),
      'Mangas': CategoryData(
        original: mangas,
        filtered: List.from(mangas),
        controller: TextEditingController(),
        cardBuilder: (movie) => MangasCard(movie: movie),
      ),
      'Graphic Novels': CategoryData(
        original: graphicNovels,
        filtered: List.from(graphicNovels),
        controller: TextEditingController(),
        cardBuilder: (movie) => GraphicCard(movie: movie),
      ),
      'Comics': CategoryData(
        original: comics,
        filtered: List.from(comics),
        controller: TextEditingController(),
        cardBuilder: (movie) => ComicsCard(movie: movie),
        listHeight: 250,
      ),
    });
  }
  void _filterCategory(String categoryKey, String query) {
    setState(() {
      _categories[categoryKey]?.filtered = _categories[categoryKey]!.original
          .where((movie) =>
          movie.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }
  Widget _buildSearchableList(String categoryKey) {
    final category = _categories[categoryKey]!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: category.isSearching
                      ?
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: TextField(
                      onChanged: (query) => _filterCategory(categoryKey, query),
                      controller: category.controller,
                      autofocus: true,
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding:
                          EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                          hintText: "Search $categoryKey...",
                          hintStyle: TextStyle(color: Colors.grey)),
                    ),
                  )
                      : Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
    onTap: (){
    Navigator.push(context, MaterialPageRoute(builder: (context) => HorizontalBooksIndex(
      list: category.filtered,
      listName: categoryKey,
    )));
    },
                      child: Text(
                        categoryKey,
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              // IconButton(
              //   icon: Icon(
              //     category.isSearching ? Icons.close : Icons.search,
              //     color: Colors.white,
              //   ),
              //   onPressed: () =>
              //       setState(() {
              //         category.isSearching = !category.isSearching;
              //         if (!category.isSearching) {
              //           category.controller.clear();
              //           _filterCategory(categoryKey, "");
              //         }
              //       }),
              // ),
            ],
          ),
        ),
        SizedBox(
          height: category.listHeight,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: category.filtered.length,
            itemBuilder: (context, index) =>
                category.cardBuilder(category.filtered[index]),
          ),
        ),
      ],
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue.shade50,
        onPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => VideoUploadScreen()));
        },
        child: Icon(Icons.cloud_upload, color: const Color(0xff6a11cb)),
      ),
      backgroundColor: const Color(0xff6a11cb),
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: _isGlobalSearching
            ? TextField(
          controller: _globalSearchController,
          autofocus: true,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: "Search all movies...",
            hintStyle: TextStyle(color: Colors.white70),
            border: InputBorder.none,
          ),
          onChanged: _performGlobalSearch,
        )
            : const Text("Vindie Stream", style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            icon: Icon(
              _isGlobalSearching ? Icons.close : Icons.search,
              color: Colors.white,
            ),
            onPressed: _toggleGlobalSearch,
          ),
        ],
        backgroundColor: const Color(0xff6a11cb),
      ),
      body: _isGlobalSearching
          ? _buildGlobalSearchResults()
          :
      SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderSection(),
            _buildSearchableList('Recommended For You'),
            _buildSearchableList('Trending Now'),
            _buildSearchableList('Shorts'),
            _buildSearchableList('TV Shows'),
            Padding(
              padding: const EdgeInsets.only(left: 2.0),
              child: _buildSearchableList('Featured Content'),
            ),
            _buildSearchableList('Mangas'),

            _buildSearchableList('Graphic Novels'),

            _buildSearchableList('Comics'),
            _buildCategorySelector(),
            _buildContentSection(),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }


  Widget _buildHeaderSection() {
    return Stack(
      children: [
        SizedBox(
          height: MediaQuery
              .of(context)
              .size
              .height * 0.25,
          width: double.infinity,
          child: PageView.builder(
            controller: _pageController,
            itemCount: banners.length,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              return Image.asset(
                banners[index],
                fit: BoxFit.fill,
                width: double.infinity,
              );
            },
          ),
        ),
        Positioned(
          bottom: 10,
          left: 10,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Salahuddin",
                style: TextStyle(fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.transparent),
              ),
              const SizedBox(height: 5),
              Row(
                children: const [
                  Icon(Icons.lock, color: Colors.transparent, size: 16),
                  SizedBox(width: 5),
                  Text("Free trial of Prime",
                      style: TextStyle(color: Colors.transparent)),
                ],
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 20,
          left: MediaQuery
              .of(context)
              .size
              .width / 2 - 20,
          child: SmoothPageIndicator(
            controller: _pageController,
            count: banners.length,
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

  Widget _buildCategorySelector() {
    return Center(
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
                  const SizedBox(width: 5),
                  _buildTabButton("Movies", 0, screenWidth),
                  _buildTabButton("Dramas", 1, screenWidth),
                  const SizedBox(width: 5),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildTabButton(String title, int index, double screenWidth) {
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.08,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: _selectedIndex == index
              ? const Color(0xff6a11cb)
              : Colors.transparent,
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

  Widget _buildContentSection() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _selectedIndex == 0 ? _buildMoviesList() : _buildDramaList(),
        ],
      ),
    );
  }

  Widget _buildMoviesList() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildCategorySection('Romance movies'),
          _romanticMoviesList(),
          _buildCategorySection('Action and adventure movies'),
          _actionMoviesList(),
          _buildCategorySection('Horror movies'),
          _horrorMoviesList(),
          _buildCategorySection('Fantasy movies'),
          _fantasyMoviesList(),
          _buildCategorySection('Emotional movies'),
          _emotionalMoviesList(),
          _buildCategorySection('Educational movies'),
          _educationMoviesList(),
          _buildCategorySection('Religious movies'),
          _religiousMoviesList(),
          SizedBox(height: 7),
        ],
      ),
    );
  }

  Widget _buildDramaList() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildCategorySection('Historical Dramas'),
          _historicalDramasList(),
          _buildCategorySection('Crime Dramas'),
          _crimeDramasList(),
          _buildCategorySection('Romantic Dramas'),
          _romanticDramasList(),
          _buildCategorySection('Medical Dramas'),
          _historicalDramasList(),
          _buildCategorySection('Family Dramas'),
          _crimeDramasList(),
          _buildCategorySection('Political Dramas'),
          _romanticDramasList(),
          _buildCategorySection('Psychological Dramas'),
          _historicalDramasList(),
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
          Text(title, style: TextStyle(
              fontSize: 12, color: Colors.white, fontWeight: FontWeight.w600)),
          IconButton(onPressed: () {

          }, icon: Icon(Icons.arrow_forward, color: Colors.white)),
        ],
      ),
    );
  }


  Widget _emotionalMoviesList() {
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

  Widget _horrorMoviesList() {
    return SizedBox(
      height: 204,
      child: ListView.builder(
        itemCount: horrorMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(moviesClass: horrorMovies[index]);
        },
      ),
    );
  }

  Widget _romanticMoviesList() {
    return SizedBox(
      height: 204,
      child: ListView.builder(
        itemCount: romanticMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(moviesClass: romanticMovies[index]);
        },
      ),
    );
  }

  Widget _actionMoviesList() {
    return SizedBox(
      height: 204,
      child: ListView.builder(
        itemCount: actionMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(moviesClass: actionMovies[index]);
        },
      ),
    );
  }

  Widget _fantasyMoviesList() {
    return SizedBox(
      height: 204,
      child: ListView.builder(
        itemCount: fantasyMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(moviesClass: fantasyMovies[index]);
        },
      ),
    );
  }

  Widget _educationMoviesList() {
    return SizedBox(
      height: 204,
      child: ListView.builder(
        itemCount: educationMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(moviesClass: educationMovies[index]);
        },
      ),
    );
  }

  Widget _religiousMoviesList() {
    return SizedBox(
      height: 204,
      child: ListView.builder(
        itemCount: religiousMovies.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return MoviesWidget(moviesClass: religiousMovies[index]);
        },
      ),
    );
  }

  Widget _historicalDramasList() {
    return SizedBox(
      height: 204,
      child: ListView.builder(
        itemCount: historicalDramas.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return DramasWidget(moviesClass: historicalDramas[index]);
        },
      ),
    );
  }

  Widget _crimeDramasList() {
    return SizedBox(
      height: 204,
      child: ListView.builder(
        itemCount: crimeDramas.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return DramasWidget(moviesClass: crimeDramas[index]);
        },
      ),
    );
  }

  Widget _romanticDramasList() {
    return SizedBox(
      height: 204,
      child: ListView.builder(
        itemCount: romanticDramas.length,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return DramasWidget(moviesClass: romanticDramas[index]);
        },
      ),
    );
  }



  Widget _buildGlobalSearchResults() {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.6,
        mainAxisSpacing: 10,
        crossAxisSpacing: 8,
      ),
      itemCount: _globalSearchResults.length,
      itemBuilder: (context, index) {
        Movie movie = _globalSearchResults[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  img: movie.imageUrl,
                  name: movie.title,
                ),
              ),
            );
          },
          child:
          Container(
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
                      child: Image.asset(
                        movie.imageUrl,
                        fit: BoxFit.fill,
                        width: double.infinity,
                        height: 150,
                      ),
                    ),


                  ],
                ),
                const SizedBox(height: 3),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Text(
                    maxLines: 1,
                    overflow:
                    TextOverflow.ellipsis,
                    movie.title,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),

                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                  child: Text(
                      maxLines: 1,
                      overflow:
                      TextOverflow.ellipsis,
                      movie.tag, style: TextStyle(color: Colors.white, fontSize: 12)),
                ),
              ],
            ),
          ),
        );
      },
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
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(img: movie.imageUrl,
            name: movie.title)));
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
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(movie.imageUrl, fit: BoxFit.fill, width: 130, height: 150),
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
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                movie.tag,
                style: const TextStyle(color: Colors.white, ),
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

class TrendingCard extends StatelessWidget {
  final Movie movie;
  const TrendingCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(img: movie.imageUrl,
            name: movie.title)));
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
                  child: Image.asset(movie.imageUrl, fit: BoxFit.fill, width: MediaQuery.of(context).size.width * 0.46, height: 150),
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
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                movie.tag,
                style: const TextStyle(color: Colors.white, ),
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

class MangasCard extends StatelessWidget {
  final Movie movie;
  const MangasCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => MangaNewsScreen()));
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
                  child: Image.asset(movie.imageUrl, fit: BoxFit.fill, width: MediaQuery.of(context).size.width * 0.46, height: 150),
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
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                movie.tag,
                style: const TextStyle(color: Colors.white, ),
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

class ShortsCard extends StatelessWidget {
  final Movie movie;
  const ShortsCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(img: movie.imageUrl,
            name: movie.title)));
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
                  child: Image.asset(movie.imageUrl, fit: BoxFit.fill, width: MediaQuery.of(context).size.width * 0.46, height: 193),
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
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                movie.tag,
                style: const TextStyle(color: Colors.white, ),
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

class TVCard extends StatelessWidget {
  final Movie movie;
  const TVCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(img: movie.imageUrl,
            name: movie.title)));
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 0.21,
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
                  child: Image.asset(movie.imageUrl, fit: BoxFit.fill,
                      width: MediaQuery.of(context).size.width * 0.21, height: 94),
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
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                movie.tag,
                style: const TextStyle(color: Colors.white, ),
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
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                movie.tag,
                style: const TextStyle(color: Colors.white, ),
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

class GraphicCard extends StatelessWidget {
  final Movie movie;
  const GraphicCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => ComicDetailScreen(img: movie.imageUrl,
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
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                movie.tag,
                style: const TextStyle(color: Colors.white, ),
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

class ComicsCard extends StatelessWidget {
  final Movie movie;
  const ComicsCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) =>
            ReelsScreens()));
      },
      child: Container(
        width: MediaQuery.of(context).size.width * 0.96,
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
                  child: Image.asset(movie.imageUrl, fit: BoxFit.fill, width: MediaQuery.of(context).size.width * 0.96, height: 193),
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
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                movie.tag,
                style: const TextStyle(color: Colors.white, ),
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