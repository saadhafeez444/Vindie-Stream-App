//
// import 'package:flutter/material.dart';
// import 'package:smooth_page_indicator/smooth_page_indicator.dart';
//
// import '../graphic_novels/detail_screen_graphic_novel.dart';
// import '../mangas_screen/mangas_list_screen.dart';
// import '../movies/detail_screen.dart';
// import '../movies/dramas_widget.dart';
// import '../movies/movies_screen.dart';
// import '../movies/movies_widget.dart';
// import '../reels_screen/reels_screens.dart';
// import '../upload_video/upload_video.dart';
//
// class MovieVideo {
//   final String title;
//   final String videoUrl; // Changed from imageUrl
//   final String tag;
//
//   MovieVideo({required this.title, required this.videoUrl, required this.tag});
// }
//
// class HomeScreenVideo extends StatefulWidget {
//   const HomeScreenVideo({super.key});
//
//   @override
//   State<HomeScreenVideo> createState() => _HomeScreenVideoState();
// }
//
// class CategoryData {
//   List<MovieVideo> original;
//   List<MovieVideo> filtered;
//   TextEditingController controller;
//   bool isSearching;
//   Widget Function(MovieVideo) cardBuilder;
//   double listHeight;
//
//   CategoryData({
//     required this.original,
//     required this.filtered,
//     required this.controller,
//     required this.cardBuilder,
//     this.isSearching = false,
//     this.listHeight = 204,
//   });
// }
//
// class _HomeScreenVideoState extends State<HomeScreenVideo> {
//   final PageController _pageController = PageController();
//   int _currentIndex = 0;
//   int _selectedIndex = 0;
//   final Map<String, CategoryData> _categories = {};
//
//   final List<String> banners = [
//     "assets/images/cover1.jpg",
//     "assets/images/cover3.jpg",
//     "assets/images/poster2.jpg",
//   ];
//   List<MovieVideo> movies = [
//     MovieVideo(
//         title: "After",
//         videoUrl: "https://www.youtube.com/watch?v=lMpmh5oghVw", // Video URL
//         tag: "NEW SEASON"
//     ),
//     MovieVideo(
//         title: "After",
//         videoUrl: "https://www.youtube.com/watch?v=lMpmh5oghVw", // Video URL
//         tag: "NEW SEASON"
//     ),
//     MovieVideo(
//         title: "After",
//         videoUrl: "https://www.youtube.com/watch?v=lMpmh5oghVw", // Video URL
//         tag: "NEW SEASON"
//     ),
//     MovieVideo(
//         title: "After",
//         videoUrl: "https://www.youtube.com/watch?v=lMpmh5oghVw", // Video URL
//         tag: "NEW SEASON"
//     ),
//     MovieVideo(
//         title: "After",
//         videoUrl: "https://www.youtube.com/watch?v=lMpmh5oghVw", // Video URL
//         tag: "NEW SEASON"
//     ),
//     // ... other movies
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     // Initialize categories
//     _categories.addAll({
//       'Featured Content': CategoryData(
//         original: movies,
//         filtered: List.from(movies),
//         controller: TextEditingController(),
//         cardBuilder: (movie) => MovieCard(movie: movie),
//       ),
//       'Trending Now': CategoryData(
//         original: movies,
//         filtered: List.from(movies),
//         controller: TextEditingController(),
//         cardBuilder: (movie) => MovieCard(movie: movie),
//       ),
//
//     });
//   }
//   void _filterCategory(String categoryKey, String query) {
//     setState(() {
//       _categories[categoryKey]?.filtered = _categories[categoryKey]!.original
//           .where((movie) =>
//           movie.title.toLowerCase().contains(query.toLowerCase()))
//           .toList();
//     });
//   }
//   Widget _buildSearchableList(String categoryKey) {
//     final category = _categories[categoryKey]!;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//           child: Row(
//             children: [
//               Expanded(
//                 child: AnimatedSwitcher(
//                   duration: const Duration(milliseconds: 300),
//                   child: category.isSearching
//                       ?
//
//
//                   Container(
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: TextField(
//                       onChanged: (query) => _filterCategory(categoryKey, query),
//                       controller: category.controller,
//                       autofocus: true,
//                       decoration: InputDecoration(
//                           border: InputBorder.none,
//                           contentPadding:
//                           EdgeInsets.symmetric(horizontal: 5, vertical: 10),
//                           hintText: "Search $categoryKey...",
//                           hintStyle: TextStyle(color: Colors.grey)),
//                     ),
//                   )
//                       : Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       categoryKey,
//                       style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               IconButton(
//                 icon: Icon(
//                   category.isSearching ? Icons.close : Icons.search,
//                   color: Colors.white,
//                 ),
//                 onPressed: () =>
//                     setState(() {
//                       category.isSearching = !category.isSearching;
//                       if (!category.isSearching) {
//                         category.controller.clear();
//                         _filterCategory(categoryKey, "");
//                       }
//                     }),
//               ),
//             ],
//           ),
//         ),
//         SizedBox(
//           height: category.listHeight,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: category.filtered.length,
//             itemBuilder: (context, index) =>
//                 category.cardBuilder(category.filtered[index]),
//           ),
//         ),
//       ],
//     );
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: Colors.blue.shade50,
//         onPressed: () {
//           Navigator.push(context,
//               MaterialPageRoute(builder: (context) => VideoUploadScreen()));
//         },
//         child: Icon(Icons.cloud_upload, color: const Color(0xff6a11cb)),
//       ),
//       backgroundColor: const Color(0xff6a11cb),
//       appBar: AppBar(
//         centerTitle: true,
//         leading: IconButton(
//             onPressed: () => Navigator.pop(context),
//             icon: const Icon(Icons.arrow_back, color: Colors.white)),
//         title: GestureDetector(
//           onTap: () =>
//               Navigator.push(context,
//                   MaterialPageRoute(builder: (context) => MoviesScreen())),
//           child: const Text(
//               "Vindie Stream", style: TextStyle(color: Colors.white)),
//         ),
//         backgroundColor: const Color(0xff6a11cb),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildHeaderSection(),
//             _buildSearchableList('Recommended For You'),
//             _buildSearchableList('Trending Now'),
//             _buildSearchableList('Shorts'),
//             _buildSearchableList('TV Shows'),
//             Padding(
//               padding: const EdgeInsets.only(left: 2.0),
//               child: _buildSearchableList('Featured Content'),
//             ),
//             _buildSearchableList('Mangas'),
//
//             _buildSearchableList('Graphic Novels'),
//
//             _buildSearchableList('Comics'),
//             _buildCategorySelector(),
//
//             const SizedBox(height: 10),
//           ],
//         ),
//       ),
//     );
//   }
//
//
//   Widget _buildHeaderSection() {
//     return Stack(
//       children: [
//         SizedBox(
//           height: MediaQuery
//               .of(context)
//               .size
//               .height * 0.25,
//           width: double.infinity,
//           child: PageView.builder(
//             controller: _pageController,
//             itemCount: banners.length,
//             onPageChanged: (index) {
//               setState(() {
//                 _currentIndex = index;
//               });
//             },
//             itemBuilder: (context, index) {
//               return Image.asset(
//                 banners[index],
//                 fit: BoxFit.fill,
//                 width: double.infinity,
//               );
//             },
//           ),
//         ),
//         Positioned(
//           bottom: 10,
//           left: 10,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 "Salahuddin",
//                 style: TextStyle(fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.transparent),
//               ),
//               const SizedBox(height: 5),
//               Row(
//                 children: const [
//                   Icon(Icons.lock, color: Colors.transparent, size: 16),
//                   SizedBox(width: 5),
//                   Text("Free trial of Prime",
//                       style: TextStyle(color: Colors.transparent)),
//                 ],
//               ),
//             ],
//           ),
//         ),
//         Positioned(
//           bottom: 20,
//           left: MediaQuery
//               .of(context)
//               .size
//               .width / 2 - 20,
//           child: SmoothPageIndicator(
//             controller: _pageController,
//             count: banners.length,
//             effect: const ExpandingDotsEffect(
//               dotHeight: 8,
//               dotWidth: 8,
//               activeDotColor: Colors.white,
//               dotColor: Colors.grey,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildCategorySelector() {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.fromLTRB(12.0, 16.0, 12.0, 8.0),
//         child: Container(
//           width: double.infinity,
//           height: 50,
//           decoration: BoxDecoration(
//             color: Colors.red.shade50,
//             borderRadius: BorderRadius.circular(25),
//           ),
//           child: LayoutBuilder(
//             builder: (context, constraints) {
//               double screenWidth = constraints.maxWidth;
//               return Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const SizedBox(width: 5),
//                   _buildTabButton("Movies", 0, screenWidth),
//                   _buildTabButton("Dramas", 1, screenWidth),
//                   const SizedBox(width: 5),
//                 ],
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTabButton(String title, int index, double screenWidth) {
//     return GestureDetector(
//       onTap: () => setState(() => _selectedIndex = index),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         padding: EdgeInsets.symmetric(
//           horizontal: screenWidth * 0.08,
//           vertical: 10,
//         ),
//         decoration: BoxDecoration(
//           color: _selectedIndex == index
//               ? const Color(0xff6a11cb)
//               : Colors.transparent,
//           borderRadius: BorderRadius.circular(25),
//         ),
//         child: FittedBox(
//           fit: BoxFit.scaleDown,
//           child: Text(
//             title,
//             style: TextStyle(
//               color: _selectedIndex == index ? Colors.white : Colors.black,
//               fontWeight: FontWeight.bold,
//               fontSize: screenWidth * 0.035,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//
//
// }
// class MovieCard extends StatelessWidget {
//   final MovieVideo movie;
//   const MovieCard({super.key, required this.movie});
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         // Navigator.push(context, MaterialPageRoute(builder: (context) =>
//         //     // DetailScreen(img: movie.imageUrl,
//         //     // name: movie.title)
//         //
//         // ));
//       },
//       child: Container(
//         width: 130,
//         margin: const EdgeInsets.only(left: 8, right: 8),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(8),
//           color: Colors.white10,
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Stack(
//               children: [
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(8),
//                   child: Image.asset(movie.videoUrl, fit: BoxFit.fill, width: 130, height: 150),
//                 ),
//
//               ],
//             ),
//             const SizedBox(height: 5),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 5),
//               child: Text(
//                 movie.title,
//                 style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 5),
//               child: Text(
//                 movie.tag,
//                 style: const TextStyle(color: Colors.white,),
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:video_player/video_player.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../graphic_novels/detail_screen_graphic_novel.dart';
import '../mangas_screen/mangas_list_screen.dart';
import '../movies/detail_screen.dart';
import '../movies/details_screen_for_movies_videos.dart';
import '../movies/dramas_widget.dart';
import '../movies/movies_screen.dart';
import '../movies/movies_widget.dart';
import '../reels_screen/reels_screens.dart';
import '../upload_video/upload_video.dart';


class MovieVideo {
  final String title;
  final String videoUrl;
  final String tag;

  MovieVideo({required this.title, required this.videoUrl, required this.tag});
}

class HomeScreenVideo extends StatefulWidget {
  const HomeScreenVideo({super.key});

  @override
  State<HomeScreenVideo> createState() => _HomeScreenVideoState();
}

class CategoryData {
  List<MovieVideo> original;
  List<MovieVideo> filtered;
  TextEditingController controller;
  bool isSearching;
  Widget Function(MovieVideo) cardBuilder;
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

class _HomeScreenVideoState extends State<HomeScreenVideo> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  int _selectedIndex = 0;
  final Map<String, CategoryData> _categories = {};
  bool _isGlobalSearching = false;
  final TextEditingController _globalSearchController = TextEditingController();
  List<MovieVideo> _globalFilteredMovies = [];

  void _filterGlobalSearch(String query) {
    List<MovieVideo> allMovies = [];
    _categories.forEach((key, value) {
      allMovies.addAll(value.original);
    });
    setState(() {

      _globalFilteredMovies = allMovies
          .where((movie) =>
          movie.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  Widget _buildGlobalSearchResults() {
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: _globalFilteredMovies.length,
      itemBuilder: (context, index) {
        final movie = _globalFilteredMovies[index];
        return MovieCard(movie: movie);
      },
    );
  }

  final List<String> banners = [
    "assets/images/cover1.jpg",
    "assets/images/cover3.jpg",
    "assets/images/poster2.jpg",
  ];

  List<MovieVideo> movies = [
    MovieVideo(
        title: "Lady of Heaven",
        videoUrl: "https://www.youtube.com/watch?v=bc9q__VbYL4",
        tag: "NEW SEASON"),
    MovieVideo(
        title: "Where Is My Home",
        videoUrl: "https://www.youtube.com/watch?v=moHa5xIOZ18",
        tag: "NEW SEASON"),
    MovieVideo(
        title: "I Beleive",
        videoUrl: "https://www.youtube.com/watch?v=1USWVZjTRw8",
        tag: "NEW SEASON"),
    MovieVideo(
        title: "Loneliness",
        videoUrl: "https://www.youtube.com/watch?v=KaUcFaI3njA",
        tag: "NEW SEASON"),
    MovieVideo(
        title: "Hyena",
        videoUrl: "https://www.youtube.com/watch?v=itRrL-rDIYg",
        tag: "NEW SEASON"),
  ];

  @override
  void initState() {
    super.initState();

    final categoriesList = [
      'Featured Content',
      'Trending Now',
      'Recommended For You',
      'Shorts',
      'TV Shows',
      'Mangas',
      'Graphic Novels',
      'Comics'
    ];

    for (var category in categoriesList) {
      _categories[category] = CategoryData(
        original: movies,
        filtered: List.from(movies),
        controller: TextEditingController(),
        cardBuilder: (movie) => MovieCard(movie: movie),
      );
    }
  }

  void _filterCategory(String categoryKey, String query) {
    if (!_categories.containsKey(categoryKey)) return; // Prevents null access

    setState(() {
      _categories[categoryKey]!.filtered = _categories[categoryKey]!.original
          .where((movie) =>
          movie.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  Widget _buildSearchableList(String categoryKey) {
    if (!_categories.containsKey(categoryKey)) {
      return const SizedBox(); // Prevents null access
    }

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
                      ? Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: TextField(
                      onChanged: (query) =>
                          _filterCategory(categoryKey, query),
                      controller: category.controller,
                      autofocus: true,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        contentPadding:
                        EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                        hintText: "Search...",
                        hintStyle: TextStyle(color: Colors.grey),
                      ),
                    ),
                  )
                      : Align(
                    alignment: Alignment.centerLeft,
                        child: Text(
                                            categoryKey,
                                            style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                                          ),
                      ),
                ),
              ),
              // IconButton(
              //   icon: Icon(
              //     category.isSearching ? Icons.close : Icons.search,
              //     color: Colors.white,
              //   ),
              //   onPressed: () => setState(() {
              //     category.isSearching = !category.isSearching;
              //     if (!category.isSearching) {
              //       category.controller.clear();
              //       _filterCategory(categoryKey, "");
              //     }
              //   }),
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
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => VideoUploadScreen()));
        },
        child: const Icon(Icons.cloud_upload, color: Color(0xff6a11cb)),
      ),
      backgroundColor: const Color(0xff6a11cb),

      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            if (_isGlobalSearching) {
              setState(() {
                _isGlobalSearching = false;
                _globalSearchController.clear();
              });
            } else {
              Navigator.pop(context);
            }
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: _isGlobalSearching
            ? TextField(
          controller: _globalSearchController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Search all movies...',
            border: InputBorder.none,
            hintStyle: TextStyle(color: Colors.white70),
          ),
          style: TextStyle(color: Colors.white),
          onChanged: _filterGlobalSearch,
        )
            : Text("Vindie Stream", style: TextStyle(color: Colors.white)),
        actions: [
          if (!_isGlobalSearching)
            IconButton(
              icon: Icon(Icons.search, color: Colors.white),
              onPressed: () {
                setState(() {
                  _isGlobalSearching = true;
                });
              },
            ),
        ],
        backgroundColor: Color(0xff6a11cb),
      ),
      body:
      _isGlobalSearching
          ? _buildGlobalSearchResults()
          : SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchableList('Recommended For You'),
            _buildSearchableList('Trending Now'),
            _buildSearchableList('Shorts'),
            _buildSearchableList('TV Shows'),
            _buildSearchableList('Featured Content'),
            _buildSearchableList('Mangas'),
            _buildSearchableList('Graphic Novels'),
            _buildSearchableList('Comics'),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}




class MovieCard extends StatefulWidget {
  final MovieVideo movie;
  const MovieCard({super.key, required this.movie});

  @override
  State<MovieCard> createState() => _MovieCardState();
}

class _MovieCardState extends State<MovieCard> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    String? videoId = YoutubePlayer.convertUrlToId(widget.movie.videoUrl);
    _controller = YoutubePlayerController(
      initialVideoId: videoId ?? '',
      flags: const YoutubePlayerFlags(autoPlay: false, mute: false),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreenForMoviesVideos(
          name: widget.movie.title,
          video: YoutubePlayer.convertUrlToId(widget.movie.videoUrl) ?? ""
        )));
      },
      child: Container(
         width: MediaQuery.of(context).size.width * 0.46, // Adjust width to prevent overflow
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          // ClipRRect(
          //   borderRadius: BorderRadius.circular(8),
          //   child: Container(
          //     width: MediaQuery.of(context).size.width * 0.46,
          //     height: 150,
          //     decoration: BoxDecoration(
          //       color: Colors.white10,
          //       borderRadius: BorderRadius.circular(8),
          //     ),
          //     child: AspectRatio(
          //         aspectRatio: 16/9,
          //         child: YoutubePlayer(
          //           controller: _controller,
          //           showVideoProgressIndicator: true,
          //         ),
          //       ),
          //   ),
          // ),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child:  AspectRatio(
                  aspectRatio: 16/9,
                  child: YoutubePlayer(
                    controller: _controller,
                    showVideoProgressIndicator: true,
                  ),
                ),
            ),

            const SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                widget.movie.title,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                widget.movie.tag,
                style: const TextStyle(color: Colors.white),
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

