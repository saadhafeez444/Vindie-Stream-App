// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:vindie_stream/views/home_screen(videos)/watchlist_movies.dart';
//
// import 'package:youtube_player_flutter/youtube_player_flutter.dart';
// import '../../model/book_model_class.dart';
// import '../../model/movies_model_class.dart';
// import '../../model/shorts_model_class.dart';
// import '../../widgets/action_button.dart';
// import '../analytics_dashboard/content_analytics.dart';
// import '../content_detail_book_info_screen/content_detail_book_info_screen.dart';
// import '../content_detail_info_screen/content_detail_info_screen.dart';
// import '../detai_movie_screen_vindie.dart';
//
// import '../welcome_screen/movie_details.dart';
//
//
//
// class HomeScreenMovies extends StatefulWidget {
//   const HomeScreenMovies({
//     super.key,
//   });
//
//   @override
//   State<HomeScreenMovies> createState() => _HomeScreenMoviesState();
// }
//
// class _HomeScreenMoviesState extends State<HomeScreenMovies> {
//   bool _isSearching = false;
//   final TextEditingController _searchController = TextEditingController();
//   List<Movie> _searchResults = [];
//   List<Movie> _allMovies = [];
//   late List<YoutubePlayerController> _featuredControllers;
//   late PageController _pageController;
//   late List<bool> _isPlayingList;
//   bool _isPlayerReady = false;
//   int _currentFeaturedIndex = 0;
//   late PageController _tabPageController;
//
//   final List<ShortModel> demo = [
//     ShortModel(
//       url: 'https://www.youtube.com/shorts/S09MN7MuLKs',
//       likes: 1234,
//       dislikes: 56,
//       shares: 78,
//       description: 'Sultan Abdul Hamid Season 5 Episode 2 Saying about history of Ertughral Ghazi , Gaza and motivite Ottoman Empire Soldiers. Very'
//           'Emotional , Motivated and Awesome scene of Sultan Abdul Hamid Drama.',
//       donate: 129,
//     ),
//     ShortModel(
//       url: 'https://www.youtube.com/shorts/O7I4s1zzdxw',
//       likes: 987,
//       dislikes: 12,
//       shares: 34,
//       description: 'Instagram Reel',
//       donate: 67,
//     ),
//     ShortModel(
//       url: 'https://www.youtube.com/shorts/kfjAf_LY7ps',
//       likes: 998,
//       dislikes: 1,
//       shares: 34,
//       description: 'Instagram Reel',
//       donate: 34,
//     ),
//     ShortModel(
//       url: 'https://www.youtube.com/shorts/0-Whx8b2FG4',
//       likes: 998,
//       dislikes: 1,
//       shares: 34,
//       description: 'Instagram Reel',
//       donate: 234,
//     ),
//     // add others…
//   ];
//
//
//   void _performSearch(String query) {
//     if (query.isEmpty) {
//       setState(() => _searchResults.clear());
//       return;
//     }
//
//     final searchTerm = query.toLowerCase();
//     setState(() {
//       _searchResults = _allMovies.where((movie) {
//         return movie.title.toLowerCase().contains(searchTerm) ||
//             movie.cast
//                 .any((actor) => actor.toLowerCase().contains(searchTerm)) ||
//             movie.director.toLowerCase().contains(searchTerm);
//       }).toList();
//     });
//   }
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
//     'https://youtu.be/BPQOf-aPa0A?si=Kiq8H2fv22NXvByU',
//     'https://www.youtube.com/watch?v=7pMcMp8yAek',
//     'https://www.youtube.com/watch?v=31LZeMC5l3o',
//     'https://www.youtube.com/watch?v=S0RqHzm1r5E',
//     'https://www.youtube.com/watch?v=I6dFAgSTsE0',
//   ];
//   final List<Movie> subscribedMovies = [
//     Movie(
//         title: 'The Lady of Heaven | Best Action Drama Movie In English | Full HD',
//         youtubeVideoId: 'https://youtu.be/bc9q__VbYL4?si=77-JfN9gD50dNDXW',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: [
//           'https://www.youtube.com/watch?v=LIF5BnugxYM',
//           'https://www.youtube.com/watch?v=dX8cybX7dSs'
//         ],
//         seasons: [
//           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//         ],
//         episodes: [
//           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//         ]),
//     Movie(
//         title: 'SEASON 1 EPISODE 1 - Ren: The Girl with the Mark',
//         youtubeVideoId: 'https://youtu.be/DwXrfN_-GuE?si=511zVzNZwTvomIJ4',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: [
//           'https://www.youtube.com/watch?v=LIF5BnugxYM',
//           'https://www.youtube.com/watch?v=dX8cybX7dSs'
//         ],
//         seasons: [
//           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//         ],
//         episodes: [
//           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//         ]),
//     Movie(
//         title: 'Since I Met U EP01 | She mistook him for her crush and kissed him | Fresh Drama Pro',
//         youtubeVideoId: 'https://youtu.be/4J3UrDSNAQk?si=wu55q4Jf0zIiAYC7',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: [
//           'https://www.youtube.com/watch?v=LIF5BnugxYM',
//           'https://www.youtube.com/watch?v=dX8cybX7dSs'
//         ],
//         seasons: [
//           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//         ],
//         episodes: [
//           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//         ]),
//     Movie(
//         title: '[English Dubbed] Top 9 Most Loved And Romantic Turkish Drama Series 2025',
//         youtubeVideoId: 'https://youtu.be/TnRBEspHvCw?si=1dkke7LtEP_5uaWt',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: [
//           'https://www.youtube.com/watch?v=LIF5BnugxYM',
//           'https://www.youtube.com/watch?v=dX8cybX7dSs'
//         ],
//         seasons: [
//           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//         ],
//         episodes: [
//           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//         ]),
//   ];
//   final List<Movie> trendingMovies = [
//     Movie(
//         title: 'Angelina Jolie - Scarlett Johansson : THE SPY | NEW Action Movie 2025 | 4K Ultra',
//         youtubeVideoId: 'https://youtu.be/-wnAtX1a9dE?si=1c-jnHexJfJ0DbND',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: [
//           'https://www.youtube.com/watch?v=LIF5BnugxYM',
//           'https://www.youtube.com/watch?v=dX8cybX7dSs'
//         ],
//         seasons: [
//           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//         ],
//         episodes: [
//           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//         ]),
//     Movie(
//         title: 'SOS',
//         youtubeVideoId: 'https://youtu.be/jwErAY9QjMA?si=2j8lXPb62TBnsu0s',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: [
//           'https://www.youtube.com/watch?v=LIF5BnugxYM',
//           'https://www.youtube.com/watch?v=dX8cybX7dSs'
//         ],
//         seasons: [
//           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//         ],
//         episodes: [
//           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//         ]),
//     Movie(
//         title: 'Rich Man Mocks Mom & Son | @DramatizeMe',
//         youtubeVideoId: 'https://youtu.be/Lx6gv0zBN8M?si=xb7pL4TrTNa53AF9',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: [
//           'https://www.youtube.com/watch?v=LIF5BnugxYM',
//           'https://www.youtube.com/watch?v=dX8cybX7dSs'
//         ],
//         seasons: [
//           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//         ],
//         episodes: [
//           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//         ]),
//     Movie(
//         title: 'SENSITIVE MATTER (Episode 1) ♥ TOP ROMANTIC MOVIES',
//         youtubeVideoId: 'https://youtu.be/ljx7ETuOJmM?si=tAtg6zNKJI4YFux9',
//         introduction: 'When the menace known as the Joker emerges...',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Jonathan Nolan',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: [
//           'https://www.youtube.com/watch?v=LIF5BnugxYM',
//           'https://www.youtube.com/watch?v=dX8cybX7dSs'
//         ],
//         seasons: [
//           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//         ],
//         episodes: [
//           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//         ]),
//   ];
//   final List<Movie> actionMovies = [
//     Movie(
//         title: 'The Owl Woman : New Action Movie 2025 | Angelina Jolie | Full Movie | 4K Ultra',
//         youtubeVideoId: 'https://youtu.be/dGiaysu3fzY?si=L2wCL-Y_eoa4LKE_',
//         introduction:
//         'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Christopher Nolan',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: [
//           'https://www.youtube.com/watch?v=LIF5BnugxYM',
//           'https://www.youtube.com/watch?v=dX8cybX7dSs'
//         ],
//         seasons: [
//           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//         ],
//         episodes: [
//           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//         ]),
//     Movie(
//         title: 'The Game Changer',
//         youtubeVideoId:
//         'https://youtu.be/JKe3BRyWU4U?si=d-T9P3Zqzf3QkQ36',
//         introduction:
//         'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: [
//           'https://www.youtube.com/watch?v=LIF5BnugxYM',
//           'https://www.youtube.com/watch?v=dX8cybX7dSs'
//         ],
//         seasons: [
//           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//         ],
//         episodes: [
//           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//         ]),
//     Movie(
//         title: 'Mera Intkam Dekhegi - Shaadi Mein Zaroor Aana Full Movie With English Subtitle - Rajkumar Rao, Kriti',
//         youtubeVideoId:
//         'https://youtu.be/ow0u5RTaIwQ?si=yyjJcYrgFisvSChb',
//         introduction:
//         'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: [
//           'https://www.youtube.com/watch?v=LIF5BnugxYM',
//           'https://www.youtube.com/watch?v=dX8cybX7dSs'
//         ],
//         seasons: [
//           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//         ],
//         episodes: [
//           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//         ]),
//     Movie(
//         title: 'Sarbjit (Full Movie): Randeep Hooda | Aishwarya Rai Bachchan | Richa Chadda | Bhushan Kumar',
//         youtubeVideoId:
//         'https://youtu.be/UUsgZEySv5k?si=O1iv41vq0igzReow',
//         introduction:
//         'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: [
//           'https://www.youtube.com/watch?v=LIF5BnugxYM',
//           'https://www.youtube.com/watch?v=dX8cybX7dSs'
//         ],
//         seasons: [
//           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//         ],
//         episodes: [
//           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//         ]),
//     Movie(
//         title: 'Ertughral Ghazi Season 1 Episode 5',
//         youtubeVideoId:
//         'https://www.youtube.com/watch?v=WPwoF-RnqHU&list=PLH7G2BzS_Zhd0O6OqtAJJ7Vlu0SvGnvNK&index=5',
//         introduction:
//         'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '2h 32m',
//         releaseDate: '2008-07-18',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Mandarin'],
//         subtitles: ['English', 'Spanish'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: [
//           'https://www.youtube.com/watch?v=LIF5BnugxYM',
//           'https://www.youtube.com/watch?v=dX8cybX7dSs'
//         ],
//         seasons: [
//           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//         ],
//         episodes: [
//           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//         ]),
//   ];
//
//
//   @override
//   void initState() {
//     super.initState();
//     _tabPageController = PageController(initialPage: _selectedTabIndex);
//     _pageController = PageController(initialPage: _currentFeaturedIndex);
//     _isPlayingList = List.generate(featuredVideos.length, (_) => false);
//     _allMovies = [...subscribedMovies, ...trendingMovies, ...actionMovies];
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
//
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
//
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//
//       body: _isSearching
//           ? _buildSearchResults()
//           : Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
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
//               ],
//             ),
//           ),
//         ],
//       ),
//
//     );
//   }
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
//                 final videoId = _extractVideoId(movie.youtubeVideoId) ?? '';
//
//                 return GestureDetector(
//                   onTap: () async {
//                     final indexInFeatured = featuredVideos
//                         .indexWhere((url) => _extractVideoId(url) == videoId);
//                     if (indexInFeatured != -1) {
//                       for (var controller in _featuredControllers) {
//                         controller.pause();
//                       }
//
//                       await _pageController.animateToPage(
//                         indexInFeatured,
//                         duration: const Duration(milliseconds: 300),
//                         curve: Curves.easeInOut,
//                       );
//
//                       await Future.delayed(Duration(milliseconds: 300));
//                       final controller = _featuredControllers[indexInFeatured];
//                       controller.load(videoId);
//
//                       Future.delayed(const Duration(milliseconds: 200), () {
//                         controller.play();
//                       });
//
//                       setState(() {
//                         _currentFeaturedIndex = indexInFeatured;
//                       });
//                     }
//                   },
//                   child: GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => ContentDetailInfoScreen(
//                             movie: movie,
//                           ),
//                         ),
//                       );
//                     },
//                     child: Container(
//                       width: 123,
//                       margin: const EdgeInsets.only(right: 12),
//                       decoration: BoxDecoration(
//                         color: Color(0xffE3E4F1),
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(8),
//                             child: Image.network(
//                               'https://img.youtube.com/vi/$videoId/0.jpg',
//                               height: 100,
//                               width: 123,
//                               fit: BoxFit.fill,
//                               errorBuilder: (context, error, stackTrace) {
//                                 return Container(
//                                   height: 100,
//                                   width: 123,
//                                   color: Color(0xffE3E4F1),
//                                   child: const Icon(Icons.error,
//                                       color: Colors.black),
//                                 );
//                               },
//                             ),
//                           ),
//
//                         ],
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//
//         ],
//       ),
//     );
//   }
//
//   // Widget _buildSearchResults() {
//   //   return Padding(
//   //     padding: const EdgeInsets.all(16.0),
//   //     child: Column(
//   //       crossAxisAlignment: CrossAxisAlignment.start,
//   //       children: [
//   //         Text(
//   //           'Search Results',
//   //           style: TextStyle(
//   //             fontSize: 18,
//   //             fontWeight: FontWeight.bold,
//   //             color: Colors.black,
//   //           ),
//   //         ),
//   //         SizedBox(height: 16),
//   //         if (_searchResults.isEmpty)
//   //           Center(
//   //             child: Text(
//   //               _searchController.text.isEmpty
//   //                   ? 'Start typing to search'
//   //                   : 'No results found',
//   //               style: TextStyle(color: Colors.grey),
//   //             ),
//   //           )
//   //         else
//   //           GridView.builder(
//   //             shrinkWrap: true,
//   //             physics: NeverScrollableScrollPhysics(),
//   //             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//   //               crossAxisCount: 2,
//   //               crossAxisSpacing: 12,
//   //               mainAxisSpacing: 12,
//   //               childAspectRatio:
//   //               1, // Is ko zyada krny sy height km ho gi 1 ka mtlb hy hitni height hy
//   //               //itni hi width hy
//   //             ),
//   //             itemCount: _searchResults.length,
//   //             itemBuilder: (context, index) {
//   //               final movie = _searchResults[index];
//   //               final videoId = _extractVideoId(movie.youtubeVideoId) ?? '';
//   //               return GestureDetector(
//   //                 onTap: () {
//   //                   Navigator.push(
//   //                     context,
//   //                     MaterialPageRoute(
//   //                       builder: (_) => MovieDetailScreen(
//   //                         movie: movie,
//   //                       ),
//   //                     ),
//   //                   );
//   //                 },
//   //                 child: Container(
//   //                   decoration: BoxDecoration(
//   //                     color: Color(0xffF5F5F5),
//   //                     borderRadius: BorderRadius.circular(10),
//   //                   ),
//   //                   child: Column(
//   //                     crossAxisAlignment: CrossAxisAlignment.start,
//   //                     mainAxisSize: MainAxisSize.min, // Add this line
//   //                     children: [
//   //                       ClipRRect(
//   //                         borderRadius: BorderRadius.circular(8),
//   //                         child: Image.network(
//   //                           'https://img.youtube.com/vi/$videoId/0.jpg',
//   //                           height: 120,
//   //                           width: double.infinity,
//   //                           fit: BoxFit.cover,
//   //                           errorBuilder: (context, error, stackTrace) {
//   //                             return Container(
//   //                               height: 120,
//   //                               color: Colors.grey[300],
//   //                               child: Icon(Icons.error),
//   //                             );
//   //                           },
//   //                         ),
//   //                       ),
//   //                       Padding(
//   //                         padding: const EdgeInsets.only(
//   //                           left: 8,
//   //                           right: 8,
//   //                           top: 8,
//   //                           bottom: 5, // Set bottom padding to 5px
//   //                         ),
//   //                         child: Column(
//   //                           crossAxisAlignment: CrossAxisAlignment.start,
//   //                           mainAxisSize: MainAxisSize.min, // Add this line
//   //                           children: [
//   //                             Text(
//   //                               movie.title,
//   //                               maxLines: 1,
//   //                               overflow: TextOverflow.ellipsis,
//   //                               style: TextStyle(
//   //                                 fontWeight: FontWeight.bold,
//   //                                 color: Colors.black,
//   //                               ),
//   //                             ),
//   //                             SizedBox(height: 4),
//   //                             Text(
//   //                               movie.director,
//   //                               maxLines: 1,
//   //                               overflow: TextOverflow.ellipsis,
//   //                               style: TextStyle(
//   //                                 color: Colors.black54,
//   //                                 fontSize: 12,
//   //                               ),
//   //                             ),
//   //                           ],
//   //                         ),
//   //                       ),
//   //                     ],
//   //                   ),
//   //                 ),
//   //               );
//   //             },
//   //           ),
//   //       ],
//   //     ),
//   //   );
//   // }
//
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
//                       for (int i = 0;
//                       i < _featuredControllers.length;
//                       i++) {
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
//                                   content: Text(
//                                       'Failed to load video: $error')),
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
//                       iconAssetPath:
//                       _isPlayingList[_currentFeaturedIndex]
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
//                         Navigator.push(context, MaterialPageRoute(builder: (context) =>
//                             WatchListMoviesScreen(
//
//                             )));
//                       },
//                       width: MediaQuery.of(context).size.width * 0.45,
//                       textColor: Color(0xff7379BA),
//                       backgroundColor: Color(0xffE3E4F1),
//                       iconAssetPath: "assets/images/add-circle.png",
//                       height: 44,
//                     ),
//                     CustomActionButton(
//                       text: "Info",
//                       onPressed: _showVideoInfo,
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
//               title: 'Trending Movies',
//               movies: subscribedMovies,
//               seeAll: () {
//                 Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                         builder: (context) => MovieListScreen(
//                           movies : subscribedMovies,
//                           title: 'Trending Movies',
//                         )));
//               }),
//           _buildSection(
//               title: 'Subscribed Movies',
//               movies: trendingMovies,
//               seeAll: () {
//                 Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                         builder: (context) => MovieListScreen(
//                           movies : trendingMovies,
//                           title: 'Subscribed Movies',
//                         )));
//               }),
//           _buildSection(
//               title: 'Subscribed Creators',
//               movies: actionMovies,
//               seeAll: () {
//                 Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                         builder: (context) => MovieListScreen(
//                           movies : actionMovies,
//                           title: 'Subscribed Creators',
//                         )));
//               }),
//           const SizedBox(height: 75),
//         ],
//       ),
//     );
//   }
//
//
//   void _showVideoInfo() {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           backgroundColor: Colors.white,
//           title:
//           const Text('Video Info', style: TextStyle(color: Colors.black)),
//           content: const Text(
//             'This is the video information. You can add details like title, description, duration, etc.',
//             style: TextStyle(color: Colors.black),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('Close'),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
//
