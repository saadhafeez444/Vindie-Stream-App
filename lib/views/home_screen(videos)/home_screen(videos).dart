import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:vindie_stream/views/books_api_screen/books_api_screen.dart';
import 'package:vindie_stream/views/watchlist_detail_screen_api/watchlist_detail_screen_api.dart';

import '../../model/shorts_model_class.dart';
import '../../widgets/action_button.dart';
import '../analytics_dashboard/content_analytics.dart';
import '../anime/anime.dart';
import '../animes_api_screen/animes_api_screen.dart';
import '../books_api_screen/books_api_screen.dart' hide Book;

import '../comics_api_screen/comics_api_screen.dart';
import '../continue_watching_api/continue_watching_api.dart';
import '../detai_movie_screen_vindie.dart';
import '../my_watchlist_screen/my_watchlist_screen.dart';
import '../profile_screen/profile_screen_light.dart';
import '../series_api_screen/series_api_screen.dart';
import '../shorts_screen/shorts_screen.dart' hide CustomActionButton, Series;
import '../welcome_screen/movie_details.dart';
import 'package:vindie_stream/views/movies_api_screen/movies_api_screen.dart';





// class VideoScreen extends StatefulWidget {
//   const VideoScreen({
//     super.key,
//   });
//
//   @override
//   State<VideoScreen> createState() => _VideoScreenState();
// }
//
// class _VideoScreenState extends State<VideoScreen> {
//   /// Fetch different categories data
//   final ApiServiceMovies _apiService = ApiServiceMovies();
//   late Future<List<Movie>> _moviesFuture;
//
//   List<Movie> _allMovies = [];
//
//   // Lists for each section, initially empty
//   List<Movie> _subscribedMovies = [];
//   List<Movie> _top50ThisWeek = [];
//   List<Movie> _top50Action = [];
//   List<Movie> _top50Romantic = [];
//   List<Movie> _top50Webtoons = [];
//
//   ///
//   /// Fetch Different Books Categories
//   final ApiService _apiServiceBooks = ApiService();
//   late Future<List<Book>> _booksFuture;
//
//   List<Book> _allBooks = [];
//   List<Book> _top50AnimeBooks = [];
//   List<Book> _top50Books = [];
//   List<Book> _top50ComicBooks = [];
//   ///
//   Future<void> _fetchVideos() async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     final String? token = prefs.getString('token');
//
//
//     if (token == null) {
//       setState(() {
//         _isLoading = false;
//         _errorMessage = 'Authentication token not found.';
//       });
//       print(_errorMessage);
//       return;
//     }
//
//     const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/videos/getVideos";
//
//     try {
//       final response = await http.get(
//         Uri.parse(apiUrl),
//         headers: {
//           'Authorization': 'Bearer $token',
//         },
//       );
//
//       if (response.statusCode == 200) {
//         final Map<String, dynamic> responseData = json.decode(response.body);
//         final List<dynamic> videosJson = responseData['videos'];
//         final List<Movie> fetchedVideos = videosJson.map((videoJson) {
//           // Parse the nested 'videoId' object into the Movie model
//           return Movie.fromJson(videoJson['videoId']);
//         }).toList();
//
//         setState(() {
//           _videos = fetchedVideos;
//           _isLoading = false;
//         });
//       } else {
//         setState(() {
//           _isLoading = false;
//           _errorMessage = 'Failed to load videos. Status Code: ${response.statusCode}';
//         });
//         print('Failed to load videos. Status Code: ${response.statusCode}');
//         print('Response body: ${response.body}');
//       }
//     } catch (e) {
//       setState(() {
//         _isLoading = false;
//         _errorMessage = 'An error occurred while fetching videos: $e';
//       });
//       print('An error occurred while fetching videos: $e');
//     }
//   }
//   List<Movie> _videos = [];
//   bool _isLoading = true;
//   String _errorMessage = '';
//   bool _isSearching = false;
//   List<Book> books = [];
//   List<Book> comicBooks = [];
//   ///For Series
//   String? _token;
//   List<Series> _series = [];
//   Future<void> _fetchDataSeries() async {
//     try {
//       await _getToken();
//       if (_token != null) {
//         await _fetchVideoSeries();
//       } else {
//         setState(() {
//           _isLoading = false;
//           _errorMessage = 'Authentication token not found. Please log in.';
//         });
//       }
//     } catch (e) {
//       setState(() {
//         _isLoading = false;
//         _errorMessage = 'An unexpected error occurred: $e';
//       });
//     }
//   }
//
//   Future<void> _getToken() async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     setState(() {
//       _token = prefs.getString('token');
//     });
//   }
//
//   Future<void> _fetchVideoSeries() async {
//     const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/videos/getVideos";
//
//     try {
//       final response = await http.get(
//         Uri.parse(apiUrl),
//         headers: {
//           'Authorization': 'Bearer $_token',
//         },
//       );
//
//       if (response.statusCode == 200) {
//         final Map<String, dynamic> responseData = json.decode(response.body);
//         final List<dynamic> videosJson = responseData['videos'];
//
//         final List<Series> fetchedSeries = videosJson.where((video) {
//           return video['videoType'] == 'Series';
//         }).map((seriesJson) {
//           return Series.fromJson(seriesJson['videoId']);
//         }).toList();
//
//         setState(() {
//           _series = fetchedSeries;
//           _isLoading = false;
//         });
//       } else {
//         setState(() {
//           _isLoading = false;
//           _errorMessage = 'Failed to load videos. Status Code: ${response.statusCode}';
//         });
//       }
//     } catch (e) {
//       setState(() {
//         _isLoading = false;
//         _errorMessage = 'An error occurred while fetching videos: $e';
//       });
//     }
//   }
//
//
//
//
//
//   bool isLoading = true;
//
//
//   final TextEditingController _searchController = TextEditingController();
//   List<Movie> _searchResults = [];
//   // List<Movie> _allMovies = [];
//   late List<YoutubePlayerController> _featuredControllers;
//
//   late PageController _pageController;
//   late List<bool> _isPlayingList;
//   bool _isPlayerReady = false;
//   int _currentFeaturedIndex = 0;
//
//   late PageController _tabPageController;
//   Future<String> loadPdfFromAssets(String assetPath, String filename) async {
//     final byteData = await rootBundle.load(assetPath);
//     final file = File('${(await getTemporaryDirectory()).path}/$filename');
//     await file.writeAsBytes(byteData.buffer.asUint8List(), flush: true);
//     return file.path;
//   }
//   // Your _runFilter function and _searchController logic remains the same.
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
//       // Note: _foundBooks is not used in the final design with sections
//     });
//   }
//   void _performSearch(String query) {
//     if (query.isEmpty) {
//       setState(() => _searchResults.clear());
//       return;
//     }
//
//     final searchTerm = query.toLowerCase();
//     setState(() {
//       _searchResults = _allMovies.where((movie) {
//         return movie.title.toLowerCase().contains(searchTerm);
//       }).toList();
//     });
//   }
//
//   final List<String> tabs = [
//     'All',
//     'Movies',
//     'Series',
//     'Shorts',
//     'Anime',
//     'Books',
//     'Comics',
//   ];
//   int _selectedTabIndex = 0;
//   final List<String> featuredVideos = [
//     'https://youtu.be/gBhhxeX13Fk?si=T0n9e19a2IEPAMzG',
//     'https://www.youtube.com/watch?v=31LZeMC5l3o',
//     'https://www.youtube.com/watch?v=7pMcMp8yAek',
//     'https://www.youtube.com/watch?v=S0RqHzm1r5E',
//     'https://www.youtube.com/watch?v=I6dFAgSTsE0',
//   ];
//   @override
//   void initState() {
//     super.initState();
//     _fetchVideos();
//     /// Fetch Series
//     _fetchDataSeries();
//     _tabPageController = PageController(initialPage: _selectedTabIndex);
//     _pageController = PageController(initialPage: _currentFeaturedIndex);
//     _isPlayingList = List.generate(featuredVideos.length, (_) => false);
//     _allMovies = [..._videos];
//     _featuredControllers = featuredVideos.map((url) {
//       final videoId = _extractVideoId(url) ?? url;
//       return YoutubePlayerController(
//         initialVideoId: videoId,
//         flags: const YoutubePlayerFlags(
//           autoPlay: false,
//           mute: false,
//           disableDragSeek: true,
//           loop: false,
//           isLive: false,
//           forceHD: true,
//           enableCaption: true,
//         ),
//       )..addListener(_videoListener);
//     }).toList();
//     ///Categories data
//     _moviesFuture = _apiService.fetchMovies().then((movies) {
//       // Once data is fetched, shuffle and assign to different lists
//       _allMovies = movies;
//       _subscribedMovies = List.from(_allMovies)..shuffle();
//       _top50ThisWeek = List.from(_allMovies)..shuffle();
//       _top50Action = List.from(_allMovies)..shuffle();
//       _top50Romantic = List.from(_allMovies)..shuffle();
//       _top50Webtoons = List.from(_allMovies)..shuffle();
//       return _allMovies;
//     });
//     ///Categories Of Books
//     _booksFuture = _apiServiceBooks.fetchBooks().then((books) {
//       _allBooks = books;
//       // Create shuffled copies for each section
//       _top50AnimeBooks = List.from(_allBooks)..shuffle();
//       _top50Books = List.from(_allBooks)..shuffle();
//       _top50ComicBooks = List.from(_allBooks)..shuffle();
//       return _allBooks;
//     });
//   }
//
//   String? _extractVideoId(String url) {
//     if (url.contains('youtube.com')) {
//       final uri = Uri.parse(url);
//       return uri.queryParameters['v'];
//     } else if (url.contains('youtu.be')) {
//       final uri = Uri.parse(url);
//       return uri.pathSegments.last;
//     }
//     return url;
//   }
//
//   void _videoListener() {
//     if (_isPlayerReady && mounted) {
//       for (int i = 0; i < _featuredControllers.length; i++) {
//         final isPlaying = _featuredControllers[i].value.isPlaying;
//         if (_isPlayingList[i] != isPlaying) {
//           setState(() {
//             _isPlayingList[i] = isPlaying;
//           });
//         }
//       }
//     }
//   }
//
//   @override
//   void deactivate() {
//     super.deactivate();
//   }
//
//   @override
//   void dispose() {
//     _pageController.dispose();
//
//     for (final controller in _featuredControllers) {
//       controller.dispose();
//     }
//     super.dispose();
//   }
//   @override
//   Widget build(BuildContext context) {
//     // if (isLoading) {
//     //   return const Scaffold(
//     //     backgroundColor: Colors.white,
//     //     body: Center(
//     //       child: CircularProgressIndicator(color: Colors.blue),
//     //     ),
//     //   );
//     // }
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: _selectedTabIndex == 3
//           ? null
//           : AppBar(
//         backgroundColor: Colors.white,
//         leading: _isSearching
//             ? IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () {
//             setState(() {
//               _isSearching = false;
//               _searchController.clear();
//             });
//           },
//         )
//             : IconButton(
//             onPressed: () {},
//             icon: Icon(
//               Icons.arrow_back,
//               color: Colors.black,
//             )),
//         title: _isSearching
//             ? TextField(
//           controller: _searchController,
//           autofocus: true,
//           decoration: InputDecoration(
//             hintText: 'Search movies...',
//             border: InputBorder.none,
//           ),
//           onChanged: (value) {
//             _performSearch(value);
//           },
//         )
//             : Image.asset(
//           "assets/images/logo_stream.png",
//           fit: BoxFit.fill,
//           width: 97,
//           height: 44,
//         ),
//         actions: [
//           if (!_isSearching)
//             Padding(
//               padding: const EdgeInsets.only(right: 9.0),
//               child: InkWell(
//                 onTap: () {
//                   setState(() => _isSearching = true);
//                 },
//                 child: Container(
//                   padding: EdgeInsets.all(14),
//                   width: 52,
//                   height: 52,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(14),
//                     color: Color(0xffE3E4F1),
//                   ),
//                   child: Center(
//                     child: Image.asset(
//                       "assets/images/search-normal.png",
//                       fit: BoxFit.fill,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           if (_isSearching)
//             IconButton(
//               icon: Icon(Icons.close, color: Colors.black),
//               onPressed: () {
//                 setState(() {
//                   _searchController.clear();
//                   _searchResults.clear();
//                   _isSearching = false;
//                 });
//               },
//             ),
//         ],
//       ),
//       body: _selectedTabIndex == 3
//           ? ShortsScreenBackend()
//           : _isSearching
//           ? _buildSearchResults()
//           : Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(
//             height: 35,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: tabs.length,
//               itemBuilder: (context, index) {
//                 return Padding(
//                   padding:
//                   const EdgeInsets.symmetric(horizontal: 8.0),
//                   child: GestureDetector(
//                     onTap: () {
//                       setState(() {
//                         _selectedTabIndex = index;
//                       });
//                       _tabPageController.animateToPage(
//                         index,
//                         duration: const Duration(milliseconds: 300),
//                         curve: Curves.easeInOut,
//                       );
//                     },
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 10, vertical: 4),
//                       decoration: BoxDecoration(
//                         color: _selectedTabIndex == index
//                             ? const Color(0xff7379BA)
//                             : Colors.transparent,
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Center(
//                         child: Text(
//                           tabs[index],
//                           style: TextStyle(
//                             color: _selectedTabIndex == index
//                                 ? Colors.white
//                                 : Colors.black,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//           Expanded(
//             child: PageView(
//               controller: _tabPageController,
//               onPageChanged: (index) {
//                 setState(() {
//                   _selectedTabIndex = index;
//                 });
//               },
//               children: [
//                 _getBody(context),
//
//                 MoviesApiScreen(),
//                 SeriesScreen(),
//                 Container(),
//                 AnimesApiScreen(),
//                 BooksScreen(),
//                 ComicsScreen(),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//   Widget _getBody(BuildContext context) {
//     return SingleChildScrollView(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 9.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 16),
//                 SizedBox(
//                   height: 250,
//                   child: PageView.builder(
//                     controller: _pageController,
//                     itemCount: featuredVideos.length,
//                     onPageChanged: (index) {
//                       setState(() {
//                         _currentFeaturedIndex = index;
//                       });
//                       for (int i = 0; i < _featuredControllers.length; i++) {
//                         if (i != index) _featuredControllers[i].pause();
//                       }
//                     },
//                     itemBuilder: (context, index) {
//                       return ClipRRect(
//                         borderRadius: BorderRadius.circular(12),
//                         child: YoutubePlayer(
//                           controller: _featuredControllers[index],
//                           showVideoProgressIndicator: true,
//                           progressIndicatorColor: Colors.blue,
//                           progressColors: const ProgressBarColors(
//                             playedColor: Colors.blue,
//                             handleColor: Colors.blueAccent,
//                           ),
//                           onReady: () {
//                             setState(() {
//                               _isPlayerReady = true;
//                             });
//                           },
//                           onEnded: (error) {
//                             debugPrint('YouTube player error: $error');
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(
//                                   content:
//                                   Text('Failed to load video: $error')),
//                             );
//                           },
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     CustomActionButton(
//                       text: _isPlayingList[_currentFeaturedIndex]
//                           ? "Pause"
//                           : "Play Now",
//                       width: MediaQuery.of(context).size.width * 0.91,
//                       iconAssetPath: _isPlayingList[_currentFeaturedIndex]
//                           ? 'assets/images/pause.png'
//                           : 'assets/images/play.png',
//                       onPressed: () {
//                         final controller =
//                         _featuredControllers[_currentFeaturedIndex];
//                         if (controller.value.isPlaying) {
//                           controller.pause();
//                         } else {
//                           controller.play();
//                         }
//                       },
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 16),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     CustomActionButton(
//                       text: "Watchlist",
//                       onPressed: () {
//                         Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (context) => MyWatchlistScreen()));
//                       },
//                       width: MediaQuery.of(context).size.width * 0.46,
//                       textColor: Color(0xff7379BA),
//                       backgroundColor: Color(0xffE3E4F1),
//                       iconAssetPath: "assets/images/add-circle.png",
//                       height: 44,
//                     ),
//                     CustomActionButton(
//                       text: "Info",
//                       // onPressed: _showVideoInfo,
//                       onPressed: () {
//                         Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (context) => ProfileScreenLight()));
//                       },
//                       width: MediaQuery.of(context).size.width * 0.45,
//                       textColor: Color(0xff7379BA),
//                       backgroundColor: Color(0xffE3E4F1),
//                       iconAssetPath: "assets/images/info-circle.png",
//                       height: 44,
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           _buildSection(
//             title: "Continue Watching",
//             movies: _videos,
//             seeAll: () {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => MoviesApiScreen()));
//             },
//           ),
//           _buildSectionSeries(
//             title: "Watching Series",
//             series: _series,
//             seeAll: () {
//              Navigator.push(context, MaterialPageRoute(builder: (context) =>
//                  SeriesScreen()));
//             },
//           ),
//
//           _buildSection(
//             title: 'Subscribed Creators',
//             movies: _subscribedMovies,
//             seeAll: () {
//               Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                       builder: (context) => MovieListScreen(
//                         movies: _subscribedMovies,
//                         title: 'Subscribed Creators',
//                       )));
//             },
//           ),
//           _buildSection(
//             title: 'Top 50 this week',
//             movies: _top50ThisWeek,
//             seeAll: () {
//               Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                       builder: (context) => MovieListScreen(
//                         movies: _top50ThisWeek,
//                         title: 'Top 50 this week',
//                       )));
//             },
//           ),
//           _buildSection(
//             title: 'Top 50 Action movies',
//             movies: _top50Action,
//             seeAll: () {
//               Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                       builder: (context) => MovieListScreen(
//                         movies: _top50Action,
//                         title: 'Top 50 Action movies',
//                       )));
//             },
//           ),
//           _buildSection(
//             title: 'Top 50 Romantic movies',
//             movies: _top50Romantic,
//             seeAll: () {
//
//               Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                       builder: (context) => MovieListScreen(
//                         movies: _top50Romantic,
//                         title: 'Top 50 Romantic movies',
//                       )));
//             },
//           ),
//
//           _buildSection(
//             title: 'Top 50 Webtoons',
//             movies: _top50Webtoons,
//             seeAll: () {
//               Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                       builder: (context) => MovieListScreen(
//                         movies: _top50Webtoons,
//                         title: 'Top 50 Webtoons',
//                       )));
//             },
//           ),
//
//           _buildSectionBook(
//             title: 'Top 50 Anime Books',
//             books: _top50AnimeBooks,
//             seeAll: () {
//             Navigator.push(context, MaterialPageRoute(builder: (context) => BooksScreen()));
//             },
//           ),
//           _buildSectionBook(
//             title: 'Top 50 Books',
//             books: _top50Books,
//             seeAll: () {
//
//               Navigator.push(context, MaterialPageRoute(builder: (context) => BooksScreen()));
//             },
//           ),
//           _buildSectionBook(
//             title: 'Top 50 Comic Books',
//             books: _top50ComicBooks,
//             seeAll: () {
//               Navigator.push(context, MaterialPageRoute(builder: (context) => BooksScreen()));
//             },
//           ),
//           const SizedBox(height: 75),
//         ],
//       ),
//     );
//   }
//   Widget _buildSearchResults() {
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Search Results',
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: Colors.black,
//             ),
//           ),
//           SizedBox(height: 16),
//           if (_searchResults.isEmpty)
//             Center(
//               child: Text(
//                 _searchController.text.isEmpty
//                     ? 'Start typing to search'
//                     : 'No results found',
//                 style: TextStyle(color: Colors.grey),
//               ),
//             )
//           else
//             GridView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 12,
//                 mainAxisSpacing: 12,
//                 childAspectRatio:
//                 1, // Is ko zyada krny sy height km ho gi 1 ka mtlb hy hitni height hy
//                 //itni hi width hy
//               ),
//               itemCount: _searchResults.length,
//               itemBuilder: (context, index) {
//                 final movie = _searchResults[index];
//                 final videoId = _extractVideoId(movie.id) ?? '';
//                 return GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => ContentDetailInfoScreenMovie(
//                           movie: movie,
//                         ),
//                       ),
//                     );
//                   },
//                   child: Container(
//                     decoration: BoxDecoration(
//                       color: Color(0xffF5F5F5),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisSize: MainAxisSize.min, // Add this line
//                       children: [
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(8),
//                           child: Image.network(
//                             'https://img.youtube.com/vi/$videoId/0.jpg',
//                             height: 120,
//                             width: double.infinity,
//                             fit: BoxFit.cover,
//                             errorBuilder: (context, error, stackTrace) {
//                               return Container(
//                                 height: 120,
//                                 color: Colors.grey[300],
//                                 child: Icon(Icons.error),
//                               );
//                             },
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.only(
//                             left: 8,
//                             right: 8,
//                             top: 8,
//                             bottom: 5, // Set bottom padding to 5px
//                           ),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             mainAxisSize: MainAxisSize.min, // Add this line
//                             children: [
//                               Text(
//                                 movie.title,
//                                 maxLines: 1,
//                                 overflow: TextOverflow.ellipsis,
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.black,
//                                 ),
//                               ),
//                               SizedBox(height: 4),
//                               Text(
//                                 movie.title,
//                                 maxLines: 1,
//                                 overflow: TextOverflow.ellipsis,
//                                 style: TextStyle(
//                                   color: Colors.black54,
//                                   fontSize: 12,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildSectionBook({
//     required String title,
//     required List<Book> books,
//     required VoidCallback seeAll,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(title,
//                   style: const TextStyle(
//                       color: Color(0xff7379BA),
//                       fontSize: 18, fontWeight: FontWeight.bold)),
//               TextButton(onPressed: seeAll, child: const Text("See All", style: TextStyle(
//                 color: Color(0xff7379BA),
//               ),)),
//             ],
//           ),
//           SizedBox(
//             height: 140,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: books.length,
//               itemBuilder: (context, index) {
//                 final book = books[index];
//                 return GestureDetector(
//                   onTap: () {
//                     //
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => ContentDetailBookInfoScreen(book: book),
//                       ),
//                     );
//                   },
//                   child: Container(
//                     margin: const EdgeInsets.only(right: 12),
//                     width: 100,
//                     // margin: const EdgeInsets.symmetric(horizontal: 5),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//
//
//                         ClipRRect(
//                           borderRadius:  BorderRadius.circular(8),
//                           child: book.bookPoster.isNotEmpty
//                               ? Image.network(
//                             height: 130,
//                             width: 100,
//                             book.bookPoster,
//                             fit: BoxFit.fill,
//                             errorBuilder: (context, error, stackTrace) =>
//                             const Center(child: Icon(Icons.book, color: Colors.grey, size: 50)),
//                           )
//                               : const Center(child: Icon(Icons.book, color: Colors.grey, size: 50)),
//                         ),
//
//                         const SizedBox(height: 8),
//
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//           const SizedBox(height: 6),
//         ],
//       ),
//     );
//   }
//
//
//   Widget _buildSection({
//     required String title,
//     required List<Movie> movies,
//     required VoidCallback seeAll,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(
//                   color: Color(0xff7379BA),
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               TextButton(
//                 onPressed: seeAll,
//                 child: const Text('See all',
//                     style: TextStyle(
//                       color: Color(0xff7379BA),
//                     )),
//               ),
//             ],
//           ),
//           SizedBox(
//             height: 100,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: movies.length,
//               itemBuilder: (context, index) {
//                 final movie = movies[index];
//                 return GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => ContentDetailInfoScreenMovie(
//                           movie: movie,
//                         ),
//                       ),
//                     );
//                   },
//                   child: Container(
//                     width: 123,
//                     margin: const EdgeInsets.only(right: 12),
//                     decoration: BoxDecoration(
//                       color: Color(0xffE3E4F1),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(8),
//                           child: Image.network(
//                             movie.moviePoster,
//                             height: 100,
//                             width: 123,
//                             fit: BoxFit.fill,
//                             errorBuilder: (context, error, stackTrace) {
//                               return Container(
//                                 height: 100,
//                                 width: 123,
//                                 color: Color(0xffE3E4F1),
//                                 child: const Icon(Icons.error,
//                                     color: Colors.black),
//                               );
//                             },
//                           ),
//                         ),
//
//                       ],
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
//
//   Widget _buildSectionSeries({
//     required String title,
//     required List<Series> series,
//     required VoidCallback seeAll,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(
//                   color: Color(0xff7379BA),
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               TextButton(
//                 onPressed: seeAll,
//                 child: const Text('See all',
//                     style: TextStyle(
//                       color: Color(0xff7379BA),
//                     )),
//               ),
//             ],
//           ),
//           SizedBox(
//             height: 100,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: series.length,
//               itemBuilder: (context, index) {
//                 final serie = series[index];
//                 // Get the poster from the first season
//                 final posterUrl = serie.seasons.isNotEmpty
//                     ? serie.seasons.first.seasonPoster
//                     : 'https://via.placeholder.com/150'; // Fallback image
//
//                 return GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => SeriesDetailScreen(
//                           series: serie,
//                         ),
//                       ),
//                     );
//                   },
//                   child: Container(
//                     width: 123,
//                     margin: const EdgeInsets.only(right: 12),
//                     decoration: BoxDecoration(
//                       color: const Color(0xffE3E4F1),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(8),
//                           child: Image.network(
//                             posterUrl,
//                             height: 100,
//                             width: 123,
//                             fit: BoxFit.fill,
//                             errorBuilder: (context, error, stackTrace) {
//                               return Container(
//                                 height: 100,
//                                 width: 123,
//                                 color: const Color(0xffE3E4F1),
//                                 child: const Icon(Icons.error,
//                                     color: Colors.black),
//                               );
//                             },
//                           ),
//                         ),
//                       ],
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
//
// }
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';





class VideoScreen extends StatefulWidget {
  const VideoScreen({
    super.key,
  });

  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> {
  /// Fetch different categories data
  final ApiServiceMovies _apiService = ApiServiceMovies();
  late Future<List<Movie>> _moviesFuture;

  List<Movie> _allMovies = [];

  // Lists for each section, initially empty
  List<Movie> _subscribedMovies = [];
  List<Movie> _top50ThisWeek = [];
  List<Movie> _top50Action = [];
  List<Movie> _top50Romantic = [];
  List<Movie> _top50Webtoons = [];

  ///
  /// Fetch Different Books Categories
  final ApiService _apiServiceBooks = ApiService();
  late Future<List<Book>> _booksFuture;

  List<Book> _allBooks = [];
  List<Book> _top50AnimeBooks = [];
  List<Book> _top50Books = [];
  List<Book> _top50ComicBooks = [];
  ///
  Future<void> _fetchVideos() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    if (token == null) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Authentication token not found.';
      });
      print(_errorMessage);
      return;
    }

    const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/videos/getVideos";

    try {
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        final List<dynamic> videosJson = responseData['videos'];
        final List<Movie> fetchedVideos = videosJson.map((videoJson) {

          return Movie.fromJson(videoJson['videoId']);
        }).toList();

        setState(() {
          _videos = fetchedVideos;
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = 'Failed to load videos. Status Code: ${response.statusCode}';
        });
        print('Failed to load videos. Status Code: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'An error occurred while fetching videos: $e';
      });
      print('An error occurred while fetching videos: $e');
    }
  }
  List<Movie> _videos = [];
  bool _isLoading = true;
  String _errorMessage = '';
  bool _isSearching = false;
  bool _showFilters = false; // NEW: State to control filter visibility
  List<Book> books = [];
  List<Book> comicBooks = [];
  ///For Series
  String? _token;
  List<Series> _series = [];
  Future<void> _fetchDataSeries() async {
    try {
      await _getToken();
      if (_token != null) {
        await _fetchVideoSeries();
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = 'Authentication token not found. Please log in.';
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'An unexpected error occurred: $e';
      });
    }
  }

  Future<void> _getToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _token = prefs.getString('token');
    });
  }

  Future<void> _fetchVideoSeries() async {
    const String apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/videos/getVideos";

    try {
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer $_token',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        final List<dynamic> videosJson = responseData['videos'];

        final List<Series> fetchedSeries = videosJson.where((video) {
          return video['videoType'] == 'Series';
        }).map((seriesJson) {
          return Series.fromJson(seriesJson['videoId']);
        }).toList();

        setState(() {
          _series = fetchedSeries;
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = 'Failed to load videos. Status Code: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'An error occurred while fetching videos: $e';
      });
    }
  }


  // NEW: State variables for search filters
  String? _selectedCreatorFilter;
  String? _selectedGenreFilter;
  String? _selectedContentTypeFilter; // 'Movies', 'Series', 'Shorts', 'Anime', 'Books', 'Comics'
  String? _selectedLanguageFilter;
  final TextEditingController _creatorSearchController = TextEditingController();


  List<String> _availableGenres = [
    'Action', 'Comedy', 'Drama', 'Horror', 'Romantic', 'LGBTQ', 'Religious',
    'Documentary', 'Foreign', 'Kids & Family', 'Thriller', 'Science Fiction',
    'Historical', 'Fantasy'
  ];
  List<String> _availableLanguages = [
    'English', 'Spanish', 'French', 'German', 'Japanese', 'Korean', 'Hindi', 'Urdu', 'Arabic'
  ];
  List<String> _availableContentTypes = [
    'All', 'Movies', 'Series', 'Shorts', 'Anime', 'Books', 'Comics'
  ];
  List<String> _availableCreators = []; // This should ideally be populated from an API or existing content

  List<dynamic> _combinedSearchResults = []; // NEW: To hold mixed search results


  final TextEditingController _searchController = TextEditingController();
  // List<Movie> _searchResults = []; // This will be replaced by _combinedSearchResults
  // List<Movie> _allMovies = []; // Already exists, used for filtering
  late List<YoutubePlayerController> _featuredControllers;

  late PageController _pageController;
  late List<bool> _isPlayingList;
  bool _isPlayerReady = false;
  int _currentFeaturedIndex = 0;

  late PageController _tabPageController;
  Future<String> loadPdfFromAssets(String assetPath, String filename) async {
    final byteData = await rootBundle.load(assetPath);
    final file = File('${(await getTemporaryDirectory()).path}/$filename');
    await file.writeAsBytes(byteData.buffer.asUint8List(), flush: true);
    return file.path;
  }

  // Your _runFilter function and _searchController logic remains the same.
  // This _runFilter function seems to be for books only.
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
      // Note: _foundBooks is not used in the final design with sections
      // If you intend to use this, you'll need a _foundBooks state variable
    });
  }

  // UPDATED: _performSearch to handle all filters and content types
  void _performSearch() {
    String query = _searchController.text.toLowerCase();
    String creatorQuery = _creatorSearchController.text.toLowerCase();

    List<dynamic> currentResults = [];

    // Filter Movies
    if (_selectedContentTypeFilter == null || _selectedContentTypeFilter == 'All' || _selectedContentTypeFilter == 'Movies') {
      currentResults.addAll(_allMovies.where((movie) {
        bool matchesQuery = query.isEmpty ||
            movie.title.toLowerCase().contains(query) ||
            movie.description.toLowerCase().contains(query);
        bool matchesGenre = _selectedGenreFilter == null || _selectedGenreFilter == 'All' ||
            movie.movieDetails.any((detail) => detail.genre.contains(_selectedGenreFilter));
        bool matchesLanguage = _selectedLanguageFilter == null || _selectedLanguageFilter == 'All' ||
            movie.movieDetails.any((detail) => detail.languages.contains(_selectedLanguageFilter));
        bool matchesCreator = creatorQuery.isEmpty || movie.creator.toLowerCase().contains(creatorQuery);
        bool matchesDirectorWriter = movie.movieDetails.any((detail) =>
        (detail.directorName?.toLowerCase().contains(query) ?? false) ||
            (detail.writerName?.toLowerCase().contains(query) ?? false)
        );
        bool matchesTags = movie.movieDetails.any((detail) =>
            detail.tags.any((tag) => tag.toLowerCase().contains(query)));
        bool matchesContentRating = _selectedContentTypeFilter == null || _selectedContentTypeFilter == 'All' ||
            movie.movieDetails.any((detail) => detail.contentRating?.toLowerCase() == _selectedContentTypeFilter?.toLowerCase());


        return matchesQuery && matchesGenre && matchesLanguage && matchesCreator && matchesDirectorWriter && matchesTags && matchesContentRating;
      }).toList());
    }


    // Filter Series
    if (_selectedContentTypeFilter == null || _selectedContentTypeFilter == 'All' || _selectedContentTypeFilter == 'Series') {
      currentResults.addAll(_series.where((seriesItem) {
        bool matchesQuery = query.isEmpty ||
            seriesItem.title.toLowerCase().contains(query) ||
            seriesItem.description.toLowerCase().contains(query);

        // Check if any episode within any season matches the filters
        bool matchesEpisodeDetails = seriesItem.seasons.any((season) =>
            season.episodes.any((episode) =>
                episode.episodeDetails.any((detail) {
                  // Assuming episodeDetails is a list of objects with the required fields
                  // A proper type for episodeDetails is needed here for clean access
                  // Example:
                  // final detailObject = detail as EpisodeDetails; // Cast to your details class
                  // bool matchesGenre = _selectedGenreFilter == null || _selectedGenreFilter == 'All' || detailObject.genre.contains(_selectedGenreFilter);
                  // bool matchesLanguage = _selectedLanguageFilter == null || _selectedLanguageFilter == 'All' || detailObject.languages.contains(_selectedLanguageFilter);
                  // bool matchesDirector = query.isEmpty || (detailObject.directorName?.toLowerCase().contains(query) ?? false);
                  // bool matchesWriter = query.isEmpty || (detailObject.writerName?.toLowerCase().contains(query) ?? false);
                  // bool matchesTags = query.isEmpty || detailObject.tags.any((tag) => tag.toLowerCase().contains(query));
                  // bool matchesContentRating = _selectedContentTypeFilter == null || _selectedContentTypeFilter == 'All' || detailObject.contentRating?.toLowerCase() == _selectedContentTypeFilter?.toLowerCase();

                  // Since episodeDetails is dynamic, we'll access it using Map<String, dynamic>
                  if (detail is Map<String, dynamic>) {
                    bool matchesGenre = _selectedGenreFilter == null || _selectedGenreFilter == 'All' ||
                        (detail['genre'] as List<dynamic>?)!.any((g) => g == _selectedGenreFilter) ?? false;
                    bool matchesLanguage = _selectedLanguageFilter == null || _selectedLanguageFilter == 'All' ||
                        (detail['languages'] as List<dynamic>?)!.any((l) => l == _selectedLanguageFilter) ?? false;
                    bool matchesDirector = query.isEmpty || (detail['directorName']?.toLowerCase().contains(query) ?? false);
                    bool matchesWriter = query.isEmpty || (detail['writerName']?.toLowerCase().contains(query) ?? false);
                    bool matchesTags = query.isEmpty || (detail['tags'] as List<dynamic>?)!.any((tag) => tag.toLowerCase().contains(query)) ?? false;
                    bool matchesContentRating = (detail['contentRating']?.toLowerCase() == _selectedContentTypeFilter?.toLowerCase());

                    return matchesGenre && matchesLanguage && matchesDirector && matchesWriter && matchesTags && matchesContentRating;
                  }
                  return false;
                })
            )
        );

        bool matchesCreator = creatorQuery.isEmpty || seriesItem.creator.toLowerCase().contains(creatorQuery);

        return matchesQuery && matchesEpisodeDetails && matchesCreator;
      }).toList());
    }

    // Filter Books
    if (_selectedContentTypeFilter == null || _selectedContentTypeFilter == 'All' || _selectedContentTypeFilter == 'Books' || _selectedContentTypeFilter == 'Comics') {
      currentResults.addAll(_allBooks.where((book) {
        bool matchesQuery = query.isEmpty ||
            book.title.toLowerCase().contains(query) ||
            book.description.toLowerCase().contains(query);

        // Check if any BookDetail object within the list matches the filters
        bool matchesBookDetails = book.bookDetails.any((detail) {
          bool matchesGenre = _selectedGenreFilter == null || _selectedGenreFilter == 'All' ||
              detail.genre.contains(_selectedGenreFilter);
          bool matchesLanguage = _selectedLanguageFilter == null || _selectedLanguageFilter == 'All' ||
              detail.languages.contains(_selectedLanguageFilter);
          bool matchesWriter = query.isEmpty || detail.writerName.toLowerCase().contains(query);
          bool matchesTags = query.isEmpty || detail.tags.any((tag) => tag.toLowerCase().contains(query));
          bool matchesContentRating = detail.contentRating.toLowerCase() == _selectedContentTypeFilter?.toLowerCase();

          return matchesGenre && matchesLanguage && matchesWriter && matchesTags && matchesContentRating;
        });

        bool matchesCreator = creatorQuery.isEmpty || book.creator.toLowerCase().contains(creatorQuery);

        // This part is incorrect as the Book model does not have a 'contentType' field.
        // The filter should likely be based on a tag or genre if you have one.
        // For now, let's remove the `matchesContentType` check unless a specific field is provided.

        return matchesQuery && matchesBookDetails && matchesCreator;
      }).toList());
    }
    // NEW: Search for users/creators - This would require a separate API call or a list of available users/creators
    // For now, it will filter based on `_availableCreators`
    List<String> userCreatorMatches = [];
    if (query.isNotEmpty && (_selectedContentTypeFilter == null || _selectedContentTypeFilter == 'All' || _selectedContentTypeFilter == 'Users')) {
      userCreatorMatches = _availableCreators.where((creator) => creator.toLowerCase().contains(query)).toList();
    }


    setState(() {
      _combinedSearchResults = currentResults; // Movies, Series, Books
      if (userCreatorMatches.isNotEmpty) {
        _combinedSearchResults.addAll(userCreatorMatches); // Add user/creator names
      }
    });
  }

  final List<String> tabs = [
    'All',
    'Movies',
    'Series',
    'Shorts',
    // 'Anime',
    'Novels',
    'Comics',
  ];
  int _selectedTabIndex = 0;
  final List<String> featuredVideos = [
    'https://youtu.be/gBhhxeX13Fk?si=T0n9e19a2IEPAMzG',
    'https://www.youtube.com/watch?v=31LZeMC5l3o',
    'https://www.youtube.com/watch?v=7pMcMp8yAek',
    'https://www.youtube.com/watch?v=S0RqHzm1r5E',
    'https://www.youtube.com/watch?v=I6dFAgSTsE0',
  ];
  @override
  void initState() {
    super.initState();
    _fetchVideos();
    /// Fetch Series
    _fetchDataSeries();
    _tabPageController = PageController(initialPage: _selectedTabIndex);
    _pageController = PageController(initialPage: _currentFeaturedIndex);
    _isPlayingList = List.generate(featuredVideos.length, (_) => false);
    _allMovies = [..._videos]; // Initialize _allMovies with _videos

    // Initialize filter defaults
    _selectedContentTypeFilter = 'All'; // Default to show all content types


    _featuredControllers = featuredVideos.map((url) {
      final videoId = _extractVideoId(url) ?? url;
      return YoutubePlayerController(
        initialVideoId: videoId,
        flags: const YoutubePlayerFlags(
          autoPlay: false,
          mute: false,
          disableDragSeek: true,
          loop: false,
          isLive: false,
          forceHD: true,
          enableCaption: true,
        ),
      )..addListener(_videoListener);
    }).toList();
    ///Categories data
    _moviesFuture = _apiService.fetchMovies().then((movies) {
      // Once data is fetched, shuffle and assign to different lists
      _allMovies = movies;
      _subscribedMovies = List.from(_allMovies)..shuffle();
      _top50ThisWeek = List.from(_allMovies)..shuffle();
      _top50Action = List.from(_allMovies)..shuffle();
      _top50Romantic = List.from(_allMovies)..shuffle();
      _top50Webtoons = List.from(_allMovies)..shuffle();

      // Populate _availableCreators from movies for initial filtering capability
      _availableCreators = _allMovies.map((movie) => movie.creator).toSet().toList();
      return _allMovies;
    });
    ///Categories Of Books
    _booksFuture = _apiServiceBooks.fetchBooks().then((books) {
      _allBooks = books;
      // Create shuffled copies for each section
      _top50AnimeBooks = List.from(_allBooks)..shuffle();
      _top50Books = List.from(_allBooks)..shuffle();
      _top50ComicBooks = List.from(_allBooks)..shuffle();

      // Add book creators to _availableCreators
      _availableCreators.addAll(_allBooks.map((book) => book.creator).toSet());
      _availableCreators = _availableCreators.toSet().toList(); // Remove duplicates
      return _allBooks;
    });
  }

  String? _extractVideoId(String url) {
    if (url.contains('youtube.com')) {
      final uri = Uri.parse(url);
      return uri.queryParameters['v'];
    } else if (url.contains('youtu.be')) {
      final uri = Uri.parse(url);
      return uri.pathSegments.last;
    }
    return url;
  }

  void _videoListener() {
    if (_isPlayerReady && mounted) {
      for (int i = 0; i < _featuredControllers.length; i++) {
        final isPlaying = _featuredControllers[i].value.isPlaying;
        if (_isPlayingList[i] != isPlaying) {
          setState(() {
            _isPlayingList[i] = isPlaying;
          });
        }
      }
    }
  }

  @override
  void deactivate() {
    super.deactivate();
  }

  @override
  void dispose() {
    _pageController.dispose();

    for (final controller in _featuredControllers) {
      controller.dispose();
    }
    _searchController.dispose();
    _creatorSearchController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _selectedTabIndex == 3
          ? null
          : AppBar(
        backgroundColor: Colors.white,
        leading: _isSearching
            ? IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            setState(() {
              _isSearching = false;
              _showFilters = false; // Hide filters when going back from search
              _searchController.clear();
              _creatorSearchController.clear();
              _combinedSearchResults.clear();
              _selectedCreatorFilter = null;
              _selectedGenreFilter = null;
              _selectedContentTypeFilter = 'All'; // Reset content type
              _selectedLanguageFilter = null;
            });
          },
        )
            : IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.arrow_back,
              color: Colors.black,
            )),
        title: _isSearching
            ? TextField(
          controller: _searchController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Search content...',
            border: InputBorder.none,
          ),
          onChanged: (value) {
            _performSearch(); // Perform search on text change
          },
        )
            : Image.asset(
          "assets/images/logo_stream.png",
          fit: BoxFit.fill,
          width: 97,
          height: 44,
        ),
        actions: [
          if (!_isSearching)
            Padding(
              padding: const EdgeInsets.only(right: 9.0),
              child: InkWell(
                onTap: () {
                  setState(() => _isSearching = true);
                },
                child: Container(
                  padding: EdgeInsets.all(14),
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Color(0xffE3E4F1),
                  ),
                  child: Center(
                    child: Image.asset(
                      "assets/images/search-normal.png",
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
            ),
          if (_isSearching)
            IconButton(
              icon: Icon(_showFilters ? Icons.filter_alt_off : Icons.filter_alt, color: Colors.black),
              onPressed: () {
                setState(() {
                  _showFilters = !_showFilters; // Toggle filter visibility
                });
              },
            ),
          if (_isSearching)
            IconButton(
              icon: Icon(Icons.close, color: Colors.black),
              onPressed: () {
                setState(() {
                  _searchController.clear();
                  _creatorSearchController.clear();
                  _combinedSearchResults.clear();
                  _isSearching = false;
                  _showFilters = false; // Hide filters when closing search
                  _selectedCreatorFilter = null;
                  _selectedGenreFilter = null;
                  _selectedContentTypeFilter = 'All'; // Reset content type
                  _selectedLanguageFilter = null;
                });
              },
            ),
        ],
      ),
      body: _selectedTabIndex == 3
          ? ShortsScreenBackend()
          : _isSearching
          ? _buildSearchFiltersAndResults() // NEW: Contains filters and results
          : Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 35,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: tabs.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8.0),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedTabIndex = index;
                      });
                      _tabPageController.animateToPage(
                        index,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: _selectedTabIndex == index
                            ? const Color(0xff7379BA)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          tabs[index],
                          style: TextStyle(
                            color: _selectedTabIndex == index
                                ? Colors.white
                                : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: PageView(
              controller: _tabPageController,
              onPageChanged: (index) {
                setState(() {
                  _selectedTabIndex = index;
                });
              },
              children: [
                _getBody(context),
                MoviesApiScreen(),
                SeriesScreen(),
                Container(),
                BooksScreen(),
                ComicsScreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // NEW: Widget to build search filters and results
  Widget _buildSearchFiltersAndResults() {
    return Column(
      children: [
        if (_showFilters)
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Filters:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                // Creator Search
                TextField(
                  controller: _creatorSearchController,
                  decoration: InputDecoration(
                    hintText: 'Search creator or user',
                    labelText: 'Creator/User',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.clear),
                      onPressed: () {
                        _creatorSearchController.clear();
                        _performSearch();
                      },
                    ),
                  ),
                  onChanged: (value) => _performSearch(),


                ),
                const SizedBox(height: 8),
                // Genre Dropdown
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: 'Genre',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  value: _selectedGenreFilter,
                  hint: const Text('Select Genre'),
                  items: ['All', ..._availableGenres].map((genre) => DropdownMenuItem(
                    value: genre == 'All' ? null : genre, // 'All' means no specific filter
                    child: Text(genre),
                  )).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedGenreFilter = value;
                      _performSearch();
                    });
                  },
                ),
                const SizedBox(height: 8),
                // Content Type Dropdown
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: 'Content Type',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  value: _selectedContentTypeFilter,
                  hint: const Text('Select Content Type'),
                  items: _availableContentTypes.map((type) => DropdownMenuItem(
                    value: type,
                    child: Text(type),
                  )).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedContentTypeFilter = value;
                      _performSearch();
                    });
                  },
                ),
                const SizedBox(height: 8),
                // Language Dropdown
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: 'Language',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  value: _selectedLanguageFilter,
                  hint: const Text('Select Language'),
                  items: ['All', ..._availableLanguages].map((language) => DropdownMenuItem(
                    value: language == 'All' ? null : language, // 'All' means no specific filter
                    child: Text(language),
                  )).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedLanguageFilter = value;
                      _performSearch();
                    });
                  },
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        Expanded(
          child: _buildSearchResults(), // Display search results below filters
        ),
      ],
    );
  }

  Widget _getBody(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 9.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                SizedBox(
                  height: 250,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: featuredVideos.length,
                    onPageChanged: (index) {
                      setState(() {
                        _currentFeaturedIndex = index;
                      });
                      for (int i = 0; i < _featuredControllers.length; i++) {
                        if (i != index) _featuredControllers[i].pause();
                      }
                    },
                    itemBuilder: (context, index) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: YoutubePlayer(
                          controller: _featuredControllers[index],
                          showVideoProgressIndicator: true,
                          progressIndicatorColor: Colors.blue,
                          progressColors: const ProgressBarColors(
                            playedColor: Colors.blue,
                            handleColor: Colors.blueAccent,
                          ),
                          onReady: () {
                            setState(() {
                              _isPlayerReady = true;
                            });
                          },
                          onEnded: (error) {
                            debugPrint('YouTube player error: $error');
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content:
                                  Text('Failed to load video: $error')),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomActionButton(
                      text: _isPlayingList[_currentFeaturedIndex]
                          ? "Pause"
                          : "Play Now",
                      width: MediaQuery.of(context).size.width * 0.91,
                      iconAssetPath: _isPlayingList[_currentFeaturedIndex]
                          ? 'assets/images/pause.png'
                          : 'assets/images/play.png',
                      onPressed: () {
                        final controller =
                        _featuredControllers[_currentFeaturedIndex];
                        if (controller.value.isPlaying) {
                          controller.pause();
                        } else {
                          controller.play();
                        }
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CustomActionButton(
                      text: "Watchlist",
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => WatchlistScreen()));
                      },
                      width: MediaQuery.of(context).size.width * 0.46,
                      textColor: Color(0xff7379BA),
                      backgroundColor: Color(0xffE3E4F1),
                      iconAssetPath: "assets/images/add-circle.png",
                      height: 44,
                    ),
                    CustomActionButton(
                      text: "Info",
                      // onPressed: _showVideoInfo,
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => ProfileScreenLight()));
                      },
                      width: MediaQuery.of(context).size.width * 0.45,
                      textColor: Color(0xff7379BA),
                      backgroundColor: Color(0xffE3E4F1),
                      iconAssetPath: "assets/images/info-circle.png",
                      height: 44,
                    ),
                  ],
                ),
              ],
            ),
          ),_buildSection(
            title: "Continue Watching",
            movies: _videos,
            seeAll: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => MoviesApiScreen()));
            },
          ),
          _buildSectionSeries(
            title: "Watching Series",
            series: _series,
            seeAll: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) =>
                  SeriesScreen()));
            },
          ),

          _buildSection(
            title: 'Subscribed Creators',
            movies: _subscribedMovies,
            seeAll: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => MovieListScreen(
                        movies: _subscribedMovies,
                        title: 'Subscribed Creators',
                      )));
            },
          ),
          _buildSection(
            title: 'Top 50 this week',
            movies: _top50ThisWeek,
            seeAll: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => MovieListScreen(
                        movies: _top50ThisWeek,
                        title: 'Top 50 this week',
                      )));
            },
          ),
          _buildSection(
            title: 'Top 50 Action movies',
            movies: _top50Action,
            seeAll: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => MovieListScreen(
                        movies: _top50Action,
                        title: 'Top 50 Action movies',
                      )));
            },
          ),
          _buildSection(
            title: 'Top 50 Romantic movies',
            movies: _top50Romantic,
            seeAll: () {

              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => MovieListScreen(
                        movies: _top50Romantic,
                        title: 'Top 50 Romantic movies',
                      )));
            },
          ),

          _buildSection(
            title: 'Top 50 Webtoons',
            movies: _top50Webtoons,
            seeAll: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => MovieListScreen(
                        movies: _top50Webtoons,
                        title: 'Top 50 Webtoons',
                      )));
            },
          ),

          _buildSectionBook(
            title: 'Top 50 Anime Books',
            books: _top50AnimeBooks,
            seeAll: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => BooksScreen()));
            },
          ),
          _buildSectionBook(
            title: 'Top 50 Books',
            books: _top50Books,
            seeAll: () {

              Navigator.push(context, MaterialPageRoute(builder: (context) => BooksScreen()));
            },
          ),
          _buildSectionBook(
            title: 'Top 50 Comic Books',
            books: _top50ComicBooks,
            seeAll: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => BooksScreen()));
            },
          ),
          const SizedBox(height: 75),
        ],
      ),
    );
  }

  // UPDATED: _buildSearchResults to display mixed content types and user/creator searches
  Widget _buildSearchResults() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Search Results',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 16),
          if (_combinedSearchResults.isEmpty && (_searchController.text.isNotEmpty || _creatorSearchController.text.isNotEmpty || _selectedGenreFilter != null || _selectedContentTypeFilter != 'All' || _selectedLanguageFilter != null))
            Center(
              child: Text(
                'No results found for your filters.',
                style: TextStyle(color: Colors.grey),
              ),
            )
          else if (_combinedSearchResults.isEmpty && _searchController.text.isEmpty && _creatorSearchController.text.isEmpty && _selectedGenreFilter == null && _selectedContentTypeFilter == 'All' && _selectedLanguageFilter == null)
            Center(
              child: Text(
                'Start typing or apply filters to search.',
                style: TextStyle(color: Colors.grey),
              ),
            )
          else
            Expanded( // Use Expanded to make GridView take available space
              child: GridView.builder(
                shrinkWrap: true,
                physics: AlwaysScrollableScrollPhysics(), // Allow scrolling
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1,
                ),
                itemCount: _combinedSearchResults.length,
                itemBuilder: (context, index) {
                  final item = _combinedSearchResults[index];

                  if (item is Movie) {
                    final movie = item;
                    final videoId = _extractVideoId(movie.videoUrl) ?? ''; // Use videoUrl for extraction
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ContentDetailInfoScreenMovie(
                              movie: movie,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(0xffF5F5F5),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                movie.moviePoster, // Use moviePoster directly
                                height: 120,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    height: 120,
                                    color: Colors.grey[300],
                                    child: Icon(Icons.error),
                                  );
                                },
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 8,
                                right: 8,
                                top: 8,
                                bottom: 5,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    movie.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    movie.creator, // Display creator
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: Colors.black54,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  } else if (item is Book) {
                    final book = item;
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
                        decoration: BoxDecoration(
                          color: Color(0xffF5F5F5),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: book.bookPoster.isNotEmpty
                                  ? Image.network(
                                book.bookPoster,
                                height: 120,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                const Center(child: Icon(Icons.book, color: Colors.grey, size: 50)),
                              )
                                  : const Center(child: Icon(Icons.book, color: Colors.grey, size: 50)),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 8,
                                right: 8,
                                top: 8,
                                bottom: 5,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    book.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    book.creator, // Display creator
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: Colors.black54,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  } else if (item is Series) {
                    final seriesItem = item;
                    final posterUrl = seriesItem.seasons.isNotEmpty
                        ? seriesItem.seasons.first.seasonPoster
                        : 'https://via.placeholder.com/150'; // Fallback image
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SeriesDetailScreen(
                              series: seriesItem,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xffF5F5F5),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                posterUrl,
                                height: 120,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    height: 120,
                                    color: Colors.grey[300],
                                    child: Icon(Icons.error),
                                  );
                                },
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 8,
                                right: 8,
                                top: 8,
                                bottom: 5,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    seriesItem.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    seriesItem.creator, // Display creator
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: Colors.black54,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  } else if (item is String) { // For user/creator names
                    return Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Color(0xffE3E4F1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          item,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    );
                  }
                  return SizedBox.shrink(); // Fallback for unhandled types
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSectionBook({
    required String title,
    required List<Book> books,
    required VoidCallback seeAll,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: const TextStyle(
                      color: Color(0xff7379BA),
                      fontSize: 18, fontWeight: FontWeight.bold)),
              TextButton(onPressed: seeAll, child: const Text("See All", style: TextStyle(
                color: Color(0xff7379BA),
              ),)),
            ],
          ),
          SizedBox(
            height: 140,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: books.length,
              itemBuilder: (context, index) {
                final book = books[index];
                return GestureDetector(
                  onTap: () {
                    //
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ContentDetailBookInfoScreen(book: book),
                      ),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    width: 100,
                    // margin: const EdgeInsets.symmetric(horizontal: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [


                        ClipRRect(
                          borderRadius:  BorderRadius.circular(8),
                          child: book.bookPoster.isNotEmpty
                              ? Image.network(
                            height: 130,
                            width: 100,
                            book.bookPoster,
                            fit: BoxFit.fill,
                            errorBuilder: (context, error, stackTrace) =>
                            const Center(child: Icon(Icons.book, color: Colors.grey, size: 50)),
                          )
                              : const Center(child: Icon(Icons.book, color: Colors.grey, size: 50)),
                        ),

                        const SizedBox(height: 8),

                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 6),
        ],
      ),
    );
  }


  Widget _buildSection({
    required String title,
    required List<Movie> movies,
    required VoidCallback seeAll,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xff7379BA),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: seeAll,
                child: const Text('See all',
                    style: TextStyle(
                      color: Color(0xff7379BA),
                    )),
              ),
            ],
          ),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: movies.length,
              itemBuilder: (context, index) {
                final movie = movies[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ContentDetailInfoScreenMovie(
                          movie: movie,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    width: 123,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: Color(0xffE3E4F1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            movie.moviePoster,
                            height: 100,
                            width: 123,
                            fit: BoxFit.fill,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 100,
                                width: 123,
                                color: Color(0xffE3E4F1),
                                child: const Icon(Icons.error,
                                    color: Colors.black),
                              );
                            },
                          ),
                        ),

                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionSeries({
    required String title,
    required List<Series> series,
    required VoidCallback seeAll,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xff7379BA),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: seeAll,
                child: const Text('See all',
                    style: TextStyle(
                      color: Color(0xff7379BA),
                    )),
              ),
            ],
          ),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: series.length,
              itemBuilder: (context, index) {
                final serie = series[index];
                // Get the poster from the first season
                final posterUrl = serie.seasons.isNotEmpty
                    ? serie.seasons.first.seasonPoster
                    : 'https://via.placeholder.com/150'; // Fallback image

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SeriesDetailScreen(
                          series: serie,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    width: 123,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xffE3E4F1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            posterUrl,
                            height: 100,
                            width: 123,
                            fit: BoxFit.fill,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 100,
                                width: 123,
                                color: const Color(0xffE3E4F1),
                                child: const Icon(Icons.error,
                                    color: Colors.black),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}


