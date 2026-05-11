//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:vindie_stream/views/home_screen(videos)/watchlist_movies.dart';
// import 'package:youtube_player_flutter/youtube_player_flutter.dart';
//
// import '../../model/book_model_class.dart';
// import '../../model/movies_model_class.dart';
// import '../../model/shorts_model_class.dart';
// import '../../widgets/action_button.dart';
// import '../analytics_dashboard/content_analytics.dart';
// import '../content_detail_book_info_screen/content_detail_book_info_screen.dart';
// import '../content_detail_info_screen/content_detail_info_screen.dart';
// import '../detai_movie_screen_vindie.dart';
// import '../my_watchlist_screen/my_watchlist_screen.dart';
// import '../profile_screen/profile_screen_light.dart';
// import '../welcome_screen/movie_details.dart';
//
// class HomeScreenSeries extends StatefulWidget {
//   const HomeScreenSeries({
//     super.key,
//   });
//
//   @override
//   State<HomeScreenSeries> createState() => _HomeScreenSeriesState();
// }
//
// class _HomeScreenSeriesState extends State<HomeScreenSeries> {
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
//     'https://youtu.be/1USWVZjTRw8?si=qk3gFGJJIF1qhcVx',
//     'https://www.youtube.com/watch?v=S0RqHzm1r5E',
//     'https://www.youtube.com/watch?v=7pMcMp8yAek',
//     'https://www.youtube.com/watch?v=31LZeMC5l3o',
//
//     'https://www.youtube.com/watch?v=I6dFAgSTsE0',
//   ];
//   final List<Movie> emotionalMovies = [
//     Movie(
//         title: 'Best Movie Drama - Born Again - Free Full Movies in English',
//         youtubeVideoId: 'https://youtu.be/BPQOf-aPa0A?si=EV8dmOc5mK55Ss2_',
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
//         title: 'Raabta (Full Movie): Sushant Singh Rajput | Kriti Sanon | Rajkummar Rao | Jim Sarbh | Varun Sharma',
//         youtubeVideoId:
//         'https://youtu.be/Iy-6jmQCcrI?si=sU2HDe2EEnyQrX0F',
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
//         'https://youtu.be/gyOFdkWx7j0?si=IOKiL_e5PzdYKgkk',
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
//         'https://youtu.be/diiWWatnO7A?si=OQ9EHk_M9lBKE1v5',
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
//   final List<Movie> romanticMovies = [
//     Movie(
//         title: 'Mary 2025',
//         youtubeVideoId: 'https://youtu.be/bQAABhezG6I?si=BSEz0WqOmJ5YkDSl',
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
//         title: 'Treasure Of The South',
//         youtubeVideoId:
//         'https://youtu.be/IERSTbm8VOk?si=2glWxqpsnnDPLzrA',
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
//         title: 'The Unknown Enemy',
//         youtubeVideoId:
//         'https://youtu.be/nVRUZaZk7aE?si=le3qYaFVexa_xfaQ',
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
//         title: 'The Boys',
//         youtubeVideoId:
//         'https://youtu.be/ztxjWC9cgtU?si=EdSfCGpvI_BrdrCH',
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
//     _allMovies = [...emotionalMovies, ...romanticMovies, ...actionMovies];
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
//                           builder: (_) => MovieDetailScreen(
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
//                           // const SizedBox(height: 9),
//                           // Padding(
//                           //   padding:
//                           //   const EdgeInsets.only(left: 4.0, right: 4.0),
//                           //   child: Row(
//                           //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           //     children: [
//                           //       IconButton(
//                           //         icon: const Icon(Icons.info_outline,
//                           //             size: 20, color: Color(0xff7379BA)),
//                           //         onPressed: _showVideoInfo,
//                           //       ),
//                           //       IconButton(
//                           //         onPressed: () {
//                           //           Navigator.push(context, MaterialPageRoute(builder: (context) =>
//                           //               ContentScreen()));
//                           //         },
//                           //         icon: const Icon(Icons.more_vert,
//                           //             size: 20, color: Color(0xff7379BA)),
//                           //       ),
//                           //     ],
//                           //   ),
//                           // ),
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
//                 final videoId = _extractVideoId(movie.youtubeVideoId) ?? '';
//                 return GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => MovieDetailScreen(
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
//                                 movie.director,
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
//               title: 'Emotional Series',
//               movies: emotionalMovies,
//               seeAll: () {
//                 Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                         builder: (context) => MovieListScreen(
//                           movies: emotionalMovies,
//                           title: 'Emotional Series',
//                         )));
//               }),
//           _buildSection(
//               title: 'Romantic Series',
//               movies: romanticMovies,
//               seeAll: () {
//                 Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                         builder: (context) => MovieListScreen(
//                           movies: romanticMovies,
//                           title: 'Romantic Series',
//                         )));
//               }),
//           _buildSection(
//               title: 'Action Series',
//               movies: actionMovies,
//               seeAll: () {
//                 Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                         builder: (context) => MovieListScreen(
//                           movies: actionMovies,
//                           title: 'Action Series',
//                         )));
//               }),
//
//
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
//
// }
