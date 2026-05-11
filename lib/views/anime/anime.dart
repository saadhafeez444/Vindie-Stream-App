// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:youtube_player_flutter/youtube_player_flutter.dart';
//
// import '../../model/movies_model_class.dart';
// import '../analytics_dashboard/content_analytics.dart';
// import '../detai_movie_screen_vindie.dart';
// import '../welcome_screen/movie_details.dart';
//
// // class Anime extends StatefulWidget {
// //
// //   final List<Movie> movies;
// //   final String title;
// //
// //
// //
// //   Anime({super.key,  required this.movies ,
// //     required this.title
// //   });
// //
// //   @override
// //   State<Anime> createState() => _AnimeState();
// // }
// //
// // class _AnimeState extends State<Anime> {
// //
// //
// //   TextEditingController _searchController = TextEditingController();
// //   List<Movie> _filteredMovies = [];
// //   late List<YoutubePlayerController> _featuredControllers;
// //   String? _extractVideoId(String url) {
// //     if (url.contains('youtube.com')) {
// //       final uri = Uri.parse(url);
// //       return uri.queryParameters['v'];
// //     } else if (url.contains('youtu.be')) {
// //       final uri = Uri.parse(url);
// //       return uri.pathSegments.last;
// //     }
// //     return url;
// //   }
// //   @override
// //   void initState() {
// //     super.initState();
// //     _filteredMovies = widget.movies;
// //   }
// //   final List<Movie> movies = [
// //     Movie(
// //         title: 'Where is my home',
// //         youtubeVideoId: 'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
// //         introduction:
// //         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
// //         cast: ['Christian Bale', 'Heath Ledger'],
// //         director: 'Mehmat Bozdagh',
// //         writer: 'Mehmat Bozdagh',
// //         imdbRating: '9.0',
// //         duration: '1h 34m',
// //         releaseDate: '2008-07-2021',
// //         genres: ['Action', 'Crime', 'Drama'],
// //         languages: ['English', 'Urdu'],
// //         subtitles: ['English', 'Urdu', 'Turkey'],
// //         tags: ['IMAX', '4K', 'Dolby'],
// //         trailers: [
// //           'https://youtu.be/nh1IPE_Liw4?si=zKRE2stazV5QXyBR',
// //           'https://youtu.be/waUShk892io?si=_TiVpy3PxoxomD-7',
// //           'https://youtu.be/Iy-6jmQCcrI?si=Oh8IuWIr2syoNScp',
// //           'https://youtu.be/Kw69V-XbV74?si=pVAN3mWaN_Iw_E8_'
// //         ],
// //         seasons: [
// //           'https://youtu.be/XnKSX-v3ADE?si=CtSZvKoMyiJsbj56',
// //           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
// //           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
// //           'https://youtu.be/6M191qGTZA4?si=2hdvcjRyVXFY8ZuX',
// //           'https://youtu.be/JqboDRLIpQM?si=pv_mvliyumJATPRT',
// //           'https://youtu.be/HczCus7E2GM?si=Y88T9H5Mf9AlgaKI'
// //         ],
// //         episodes: [
// //           'https://youtu.be/JbrWQTv37qA?si=3EgeASLNwxtIVtgk',
// //           'https://youtu.be/htwtV6qsSVo?si=UqnKk8jkm4NmbKIV',
// //           'https://youtu.be/gyOFdkWx7j0?si=_0rq_bcdl2tQ4127',
// //           'https://youtu.be/KBHWaEnsv0w?si=5IcBhObClNu_JACF',
// //           'https://youtu.be/gUOIa70i6XU?si=zmSMHP22ggouCoMm',
// //           'https://youtu.be/nh1IPE_Liw4?si=zKRE2stazV5QXyBR',
// //           'https://youtu.be/4J3UrDSNAQk?si=FJ0k3B27k7EO4bJI',
// //           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
// //           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
// //         ]),
// //     Movie(
// //         title: 'Korolous Osman Season 1 Episode 2',
// //         youtubeVideoId: 'https://www.youtube.com/watch?v=DAUvTlb0BQo',
// //         introduction:
// //         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
// //         cast: ['Christian Bale', 'Heath Ledger'],
// //         director: 'Mehmat Bozdagh',
// //         writer: 'Mehmat Bozdagh',
// //         imdbRating: '9.0',
// //         duration: '1h 34m',
// //         releaseDate: '2008-07-2021',
// //         genres: ['Action', 'Crime', 'Drama'],
// //         languages: ['English', 'Urdu'],
// //         subtitles: ['English', 'Urdu', 'Turkey'],
// //         tags: ['IMAX', '4K', 'Dolby'],
// //         trailers: [
// //           'https://www.youtube.com/watch?v=LIF5BnugxYM',
// //           'https://www.youtube.com/watch?v=dX8cybX7dSs'
// //         ],
// //         seasons: [
// //           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
// //           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
// //         ],
// //         episodes: [
// //           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
// //           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
// //         ]),
// //     Movie(
// //         title: 'Korolous Osman Season 1 Episode 3',
// //         youtubeVideoId: 'https://www.youtube.com/watch?v=PMeHdc25BGE',
// //         introduction:
// //         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
// //         cast: ['Christian Bale', 'Heath Ledger'],
// //         director: 'Mehmat Bozdagh',
// //         writer: 'Mehmat Bozdagh',
// //         imdbRating: '9.0',
// //         duration: '1h 34m',
// //         releaseDate: '2008-07-2021',
// //         genres: ['Action', 'Crime', 'Drama'],
// //         languages: ['English', 'Urdu'],
// //         subtitles: ['English', 'Urdu', 'Turkey'],
// //         tags: ['IMAX', '4K', 'Dolby'],
// //         trailers: [
// //           'https://www.youtube.com/watch?v=LIF5BnugxYM',
// //           'https://www.youtube.com/watch?v=dX8cybX7dSs'
// //         ],
// //         seasons: [
// //           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
// //           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
// //         ],
// //         episodes: [
// //           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
// //           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
// //         ]),
// //     Movie(
// //         title: 'Korolous Osman Season 1 Episode 4',
// //         youtubeVideoId: 'https://www.youtube.com/watch?v=I6dFAgSTsE0',
// //         introduction:
// //         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
// //         cast: ['Christian Bale', 'Heath Ledger'],
// //         director: 'Mehmat Bozdagh',
// //         writer: 'Mehmat Bozdagh',
// //         imdbRating: '9.0',
// //         duration: '1h 34m',
// //         releaseDate: '2008-07-2021',
// //         genres: ['Action', 'Crime', 'Drama'],
// //         languages: ['English', 'Urdu'],
// //         subtitles: ['English', 'Urdu', 'Turkey'],
// //         tags: ['IMAX', '4K', 'Dolby'],
// //         trailers: [
// //           'https://www.youtube.com/watch?v=LIF5BnugxYM',
// //           'https://www.youtube.com/watch?v=dX8cybX7dSs'
// //         ],
// //         seasons: [
// //           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
// //           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
// //         ],
// //         episodes: [
// //           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
// //           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
// //         ]),
// //     Movie(
// //         title: 'Korolous Osman Season 1 Episode 5',
// //         youtubeVideoId:
// //         'https://www.youtube.com/watch?v=5AGmv01QjLE&list=PLdZNFVCDo_1fkchXDq5GLm1kEn77Fn9jl&index=64',
// //         introduction:
// //         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
// //         cast: ['Christian Bale', 'Heath Ledger'],
// //         director: 'Mehmat Bozdagh',
// //         writer: 'Mehmat Bozdagh',
// //         imdbRating: '9.0',
// //         duration: '1h 34m',
// //         releaseDate: '2008-07-2021',
// //         genres: ['Action', 'Crime', 'Drama'],
// //         languages: ['English', 'Urdu'],
// //         subtitles: ['English', 'Urdu', 'Turkey'],
// //         tags: ['IMAX', '4K', 'Dolby'],
// //         trailers: [
// //           'https://www.youtube.com/watch?v=LIF5BnugxYM',
// //           'https://www.youtube.com/watch?v=dX8cybX7dSs'
// //         ],
// //         seasons: [
// //           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
// //           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
// //         ],
// //         episodes: [
// //           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
// //           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
// //         ]),
// //   ];
// //
// //   bool _isSearching = false;
// //   final List<String> featuredVideos = [
// //     'https://www.youtube.com/watch?v=31LZeMC5l3o',
// //     'https://www.youtube.com/watch?v=7pMcMp8yAek',
// //     'https://www.youtube.com/watch?v=S0RqHzm1r5E',
// //     'https://www.youtube.com/watch?v=I6dFAgSTsE0',
// //   ];
// //
// //   final List<Movie> featuredMovies = [
// //     Movie(
// //         title: 'Ertughral Ghazi Season 1 Episode 1',
// //         youtubeVideoId: 'https://www.youtube.com/watch?v=fa89NxhAKis&t=2s',
// //         introduction:
// //         'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
// //         cast: ['Christian Bale', 'Heath Ledger'],
// //         director: 'Christopher Nolan',
// //         writer: 'Mehmat Bozdagh',
// //         imdbRating: '9.0',
// //         duration: '2h 32m',
// //         releaseDate: '2008-07-18',
// //         genres: ['Action', 'Crime', 'Drama'],
// //         languages: ['English', 'Mandarin'],
// //         subtitles: ['English', 'Spanish'],
// //         tags: ['IMAX', '4K', 'Dolby'],
// //         trailers: [
// //           'https://www.youtube.com/watch?v=LIF5BnugxYM',
// //           'https://www.youtube.com/watch?v=dX8cybX7dSs'
// //         ],
// //         seasons: [
// //           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
// //           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
// //         ],
// //         episodes: [
// //           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
// //           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
// //         ]),
// //     Movie(
// //         title: 'Ertughral Ghazi Season 1 Episode 2',
// //         youtubeVideoId:
// //         'https://www.youtube.com/watch?v=EXdtyUnUpGY&list=PLH7G2BzS_Zhd0O6OqtAJJ7Vlu0SvGnvNK&index=2',
// //         introduction:
// //         'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
// //         cast: ['Christian Bale', 'Heath Ledger'],
// //         director: 'Mehmat Bozdagh',
// //         writer: 'Mehmat Bozdagh',
// //         imdbRating: '9.0',
// //         duration: '2h 32m',
// //         releaseDate: '2008-07-18',
// //         genres: ['Action', 'Crime', 'Drama'],
// //         languages: ['English', 'Mandarin'],
// //         subtitles: ['English', 'Spanish'],
// //         tags: ['IMAX', '4K', 'Dolby'],
// //         trailers: [
// //           'https://www.youtube.com/watch?v=LIF5BnugxYM',
// //           'https://www.youtube.com/watch?v=dX8cybX7dSs'
// //         ],
// //         seasons: [
// //           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
// //           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
// //         ],
// //         episodes: [
// //           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
// //           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
// //         ]),
// //     Movie(
// //         title: 'Ertughral Ghazi Season 1 Episode 3',
// //         youtubeVideoId:
// //         'https://www.youtube.com/watch?v=U5sJ59S6mNs&list=PLH7G2BzS_Zhd0O6OqtAJJ7Vlu0SvGnvNK&index=3',
// //         introduction:
// //         'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
// //         cast: ['Christian Bale', 'Heath Ledger'],
// //         director: 'Mehmat Bozdagh',
// //         writer: 'Mehmat Bozdagh',
// //         imdbRating: '9.0',
// //         duration: '2h 32m',
// //         releaseDate: '2008-07-18',
// //         genres: ['Action', 'Crime', 'Drama'],
// //         languages: ['English', 'Mandarin'],
// //         subtitles: ['English', 'Spanish'],
// //         tags: ['IMAX', '4K', 'Dolby'],
// //         trailers: [
// //           'https://www.youtube.com/watch?v=LIF5BnugxYM',
// //           'https://www.youtube.com/watch?v=dX8cybX7dSs'
// //         ],
// //         seasons: [
// //           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
// //           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
// //         ],
// //         episodes: [
// //           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
// //           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
// //         ]),
// //     Movie(
// //         title: 'Ertughral Ghazi Season 1 Episode 4',
// //         youtubeVideoId:
// //         'https://www.youtube.com/watch?v=l0GN8_iwDwE&list=PLH7G2BzS_Zhd0O6OqtAJJ7Vlu0SvGnvNK&index=4',
// //         introduction:
// //         'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
// //         cast: ['Christian Bale', 'Heath Ledger'],
// //         director: 'Mehmat Bozdagh',
// //         writer: 'Mehmat Bozdagh',
// //         imdbRating: '9.0',
// //         duration: '2h 32m',
// //         releaseDate: '2008-07-18',
// //         genres: ['Action', 'Crime', 'Drama'],
// //         languages: ['English', 'Mandarin'],
// //         subtitles: ['English', 'Spanish'],
// //         tags: ['IMAX', '4K', 'Dolby'],
// //         trailers: [
// //           'https://www.youtube.com/watch?v=LIF5BnugxYM',
// //           'https://www.youtube.com/watch?v=dX8cybX7dSs'
// //         ],
// //         seasons: [
// //           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
// //           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
// //         ],
// //         episodes: [
// //           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
// //           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
// //         ]),
// //     Movie(
// //         title: 'Ertughral Ghazi Season 1 Episode 5',
// //         youtubeVideoId:
// //         'https://www.youtube.com/watch?v=WPwoF-RnqHU&list=PLH7G2BzS_Zhd0O6OqtAJJ7Vlu0SvGnvNK&index=5',
// //         introduction:
// //         'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
// //         cast: ['Christian Bale', 'Heath Ledger'],
// //         director: 'Mehmat Bozdagh',
// //         writer: 'Mehmat Bozdagh',
// //         imdbRating: '9.0',
// //         duration: '2h 32m',
// //         releaseDate: '2008-07-18',
// //         genres: ['Action', 'Crime', 'Drama'],
// //         languages: ['English', 'Mandarin'],
// //         subtitles: ['English', 'Spanish'],
// //         tags: ['IMAX', '4K', 'Dolby'],
// //         trailers: [
// //           'https://www.youtube.com/watch?v=LIF5BnugxYM',
// //           'https://www.youtube.com/watch?v=dX8cybX7dSs'
// //         ],
// //         seasons: [
// //           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
// //           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
// //         ],
// //         episodes: [
// //           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
// //           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
// //         ]),
// //   ];
// //   final List<Movie> trendingMovies = [
// //     Movie(
// //         title: 'Sultan Abdul Hamid Season 1 Episode 1',
// //         youtubeVideoId: 'https://www.youtube.com/watch?v=GyqbUrT_7j8',
// //         introduction: 'When the menace known as the Joker emerges...',
// //         cast: ['Christian Bale', 'Heath Ledger'],
// //         director: 'Christopher Nolan',
// //         writer: 'Jonathan Nolan',
// //         imdbRating: '9.0',
// //         duration: '2h 32m',
// //         releaseDate: '2008-07-18',
// //         genres: ['Action', 'Crime', 'Drama'],
// //         languages: ['English', 'Mandarin'],
// //         subtitles: ['English', 'Spanish'],
// //         tags: ['IMAX', '4K', 'Dolby'],
// //         trailers: [
// //           'https://www.youtube.com/watch?v=LIF5BnugxYM',
// //           'https://www.youtube.com/watch?v=dX8cybX7dSs'
// //         ],
// //         seasons: [
// //           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
// //           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
// //         ],
// //         episodes: [
// //           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
// //           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
// //         ]),
// //     Movie(
// //         title: 'The Dark Knight',
// //         youtubeVideoId: 'https://www.youtube.com/watch?v=JxzZxdht-XY&t=8344s',
// //         introduction: 'When the menace known as the Joker emerges...',
// //         cast: ['Christian Bale', 'Heath Ledger'],
// //         director: 'Christopher Nolan',
// //         writer: 'Jonathan Nolan',
// //         imdbRating: '9.0',
// //         duration: '2h 32m',
// //         releaseDate: '2008-07-18',
// //         genres: ['Action', 'Crime', 'Drama'],
// //         languages: ['English', 'Mandarin'],
// //         subtitles: ['English', 'Spanish'],
// //         tags: ['IMAX', '4K', 'Dolby'],
// //         trailers: [
// //           'https://www.youtube.com/watch?v=LIF5BnugxYM',
// //           'https://www.youtube.com/watch?v=dX8cybX7dSs'
// //         ],
// //         seasons: [
// //           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
// //           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
// //         ],
// //         episodes: [
// //           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
// //           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
// //         ]),
// //     Movie(
// //         title: 'The Dark Knight',
// //         youtubeVideoId: 'https://www.youtube.com/watch?v=JxzZxdht-XY&t=8344s',
// //         introduction: 'When the menace known as the Joker emerges...',
// //         cast: ['Christian Bale', 'Heath Ledger'],
// //         director: 'Christopher Nolan',
// //         writer: 'Jonathan Nolan',
// //         imdbRating: '9.0',
// //         duration: '2h 32m',
// //         releaseDate: '2008-07-18',
// //         genres: ['Action', 'Crime', 'Drama'],
// //         languages: ['English', 'Mandarin'],
// //         subtitles: ['English', 'Spanish'],
// //         tags: ['IMAX', '4K', 'Dolby'],
// //         trailers: [
// //           'https://www.youtube.com/watch?v=LIF5BnugxYM',
// //           'https://www.youtube.com/watch?v=dX8cybX7dSs'
// //         ],
// //         seasons: [
// //           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
// //           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
// //         ],
// //         episodes: [
// //           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
// //           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
// //         ]),
// //   ];
// //   final List<Movie> randomMovies = [
// //     Movie(
// //         title: 'Sultan Abdul Hamid Season 1 Episode 1',
// //         youtubeVideoId: 'https://www.youtube.com/watch?v=GyqbUrT_7j8',
// //         introduction: 'When the menace known as the Joker emerges...',
// //         cast: ['Christian Bale', 'Heath Ledger'],
// //         director: 'Christopher Nolan',
// //         writer: 'Jonathan Nolan',
// //         imdbRating: '9.0',
// //         duration: '2h 32m',
// //         releaseDate: '2008-07-18',
// //         genres: ['Action', 'Crime', 'Drama'],
// //         languages: ['English', 'Mandarin'],
// //         subtitles: ['English', 'Spanish'],
// //         tags: ['IMAX', '4K', 'Dolby'],
// //         trailers: [
// //           'https://www.youtube.com/watch?v=LIF5BnugxYM',
// //           'https://www.youtube.com/watch?v=dX8cybX7dSs'
// //         ],
// //         seasons: [
// //           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
// //           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
// //         ],
// //         episodes: [
// //           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
// //           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
// //         ]),
// //     Movie(
// //         title: 'The Dark Knight',
// //         youtubeVideoId: 'https://www.youtube.com/watch?v=JxzZxdht-XY&t=8344s',
// //         introduction: 'When the menace known as the Joker emerges...',
// //         cast: ['Christian Bale', 'Heath Ledger'],
// //         director: 'Christopher Nolan',
// //         writer: 'Jonathan Nolan',
// //         imdbRating: '9.0',
// //         duration: '2h 32m',
// //         releaseDate: '2008-07-18',
// //         genres: ['Action', 'Crime', 'Drama'],
// //         languages: ['English', 'Mandarin'],
// //         subtitles: ['English', 'Spanish'],
// //         tags: ['IMAX', '4K', 'Dolby'],
// //         trailers: [
// //           'https://www.youtube.com/watch?v=LIF5BnugxYM',
// //           'https://www.youtube.com/watch?v=dX8cybX7dSs'
// //         ],
// //         seasons: [
// //           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
// //           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
// //         ],
// //         episodes: [
// //           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
// //           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
// //         ]),
// //     Movie(
// //         title: 'The Dark Knight',
// //         youtubeVideoId: 'https://www.youtube.com/watch?v=JxzZxdht-XY&t=8344s',
// //         introduction: 'When the menace known as the Joker emerges...',
// //         cast: ['Christian Bale', 'Heath Ledger'],
// //         director: 'Christopher Nolan',
// //         writer: 'Jonathan Nolan',
// //         imdbRating: '9.0',
// //         duration: '2h 32m',
// //         releaseDate: '2008-07-18',
// //         genres: ['Action', 'Crime', 'Drama'],
// //         languages: ['English', 'Mandarin'],
// //         subtitles: ['English', 'Spanish'],
// //         tags: ['IMAX', '4K', 'Dolby'],
// //         trailers: [
// //           'https://www.youtube.com/watch?v=LIF5BnugxYM',
// //           'https://www.youtube.com/watch?v=dX8cybX7dSs'
// //         ],
// //         seasons: [
// //           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
// //           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
// //         ],
// //         episodes: [
// //           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
// //           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
// //         ]),
// //   ];
// //   bool isLoading = true;
// //
// //   List<Movie> _searchResults = [];
// //   List<Movie> _allMovies = [];
// //   late PageController _pageController;
// //   late List<bool> _isPlayingList;
// //   bool _isPlayerReady = false;
// //   int _currentFeaturedIndex = 0;
// //   late PageController _tabPageController;
// //   void _filterBooks(String query) {
// //     setState(() {
// //       _filteredMovies = widget.movies
// //           .where((book) => book.title.toLowerCase().contains(query.toLowerCase()))
// //           .toList();
// //     });
// //   }
// //
// //   String extractYoutubeId(String url) {
// //     RegExp regExp = RegExp(
// //       r'^.*(?:(?:youtu\.be\/|v\/|vi\/|u\/\w\/|embed\/)|(?:(?:watch)?\?v(?:i)?=|\&v(?:i)?=))([^#\&\?]*).*',
// //       caseSensitive: false,
// //     );
// //     Match? match = regExp.firstMatch(url);
// //     return match != null && match.group(1) != null ? match.group(1)! : url;
// //   }
// //
// //
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //   backgroundColor: Colors.white,
// //       body: _getBody(context)
// //     );
// //   }
// //   Widget _getBody(BuildContext context) {
// //     return SingleChildScrollView(
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //
// //           _buildSection(
// //               title: 'Continue Watching',
// //               movies: movies,
// //               seeAll: () {
// //                 Navigator.push(
// //                     context,
// //                     MaterialPageRoute(
// //                         builder: (context) => MovieListScreen(
// //                           movies: movies,
// //                           title: 'Continue Watching',
// //                         )));
// //               }),
// //           _buildSection(
// //               title: 'Trending Now',
// //               movies: movies,
// //               seeAll: () {
// //                 Navigator.push(
// //                     context,
// //                     MaterialPageRoute(
// //                         builder: (context) => MovieListScreen(
// //                           movies: movies,
// //                           title: 'Trending Now',
// //                         )));
// //               }),
// //           _buildSection(
// //               title: 'Subscribed Creators',
// //               movies: movies,
// //               seeAll: () {
// //                 Navigator.push(
// //                     context,
// //                     MaterialPageRoute(
// //                         builder: (context) => MovieListScreen(
// //                           movies: movies,
// //                           title: 'Subscribed Creators',
// //                         )));
// //               }),
// //           _buildSection(
// //               title: 'Top 50 this week',
// //               movies: movies,
// //               seeAll: () {
// //                 Navigator.push(
// //                     context,
// //                     MaterialPageRoute(
// //                         builder: (context) => MovieListScreen(
// //                           movies: movies,
// //                           title: 'Subscribed Creators',
// //                         )));
// //               }),
// //           _buildSection(
// //               title: 'Top 50 Action movies',
// //               movies: movies,
// //               seeAll: () {
// //                 Navigator.push(
// //                     context,
// //                     MaterialPageRoute(
// //                         builder: (context) => MovieListScreen(
// //                           movies: movies,
// //                           title: 'Subscribed Creators',
// //                         )));
// //               }),
// //           _buildSection(
// //               title: 'Top 50 Romantic movies',
// //               movies: movies,
// //               seeAll: () {
// //                 Navigator.push(
// //                     context,
// //                     MaterialPageRoute(
// //                         builder: (context) => MovieListScreen(
// //                           movies: movies,
// //                           title: 'Subscribed Creators',
// //                         )));
// //               }),
// //
// //
// //           const SizedBox(height: 75),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   Widget _buildSection({
// //     required String title,
// //     required List<Movie> movies,
// //     required VoidCallback seeAll,
// //   }) {
// //     return Padding(
// //       padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //             children: [
// //               Text(
// //                 title,
// //                 style: const TextStyle(
// //                   color: Color(0xff7379BA),
// //                   fontSize: 18,
// //                   fontWeight: FontWeight.bold,
// //                 ),
// //               ),
// //               TextButton(
// //                 onPressed: seeAll,
// //                 child: const Text('See all',
// //                     style: TextStyle(
// //                       color: Color(0xff7379BA),
// //                     )),
// //               ),
// //             ],
// //           ),
// //           SizedBox(
// //             height: 159,
// //             child: ListView.builder(
// //               scrollDirection: Axis.horizontal,
// //               itemCount: movies.length,
// //               itemBuilder: (context, index) {
// //                 final movie = movies[index];
// //                 final videoId = _extractVideoId(movie.youtubeVideoId) ?? '';
// //
// //                 return GestureDetector(
// //                   onTap: () async {
// //                     final indexInFeatured = featuredVideos
// //                         .indexWhere((url) => _extractVideoId(url) == videoId);
// //                     if (indexInFeatured != -1) {
// //                       for (var controller in _featuredControllers) {
// //                         controller.pause();
// //                       }
// //
// //                       await _pageController.animateToPage(
// //                         indexInFeatured,
// //                         duration: const Duration(milliseconds: 300),
// //                         curve: Curves.easeInOut,
// //                       );
// //
// //                       await Future.delayed(Duration(milliseconds: 300));
// //                       final controller = _featuredControllers[indexInFeatured];
// //                       controller.load(videoId);
// //
// //                       Future.delayed(const Duration(milliseconds: 200), () {
// //                         controller.play();
// //                       });
// //
// //                       setState(() {
// //                         _currentFeaturedIndex = indexInFeatured;
// //                       });
// //                     }
// //                   },
// //                   child: GestureDetector(
// //                     onTap: () {
// //                       Navigator.push(
// //                         context,
// //                         MaterialPageRoute(
// //                           builder: (_) => MovieDetailScreen(
// //                             movie: movie,
// //                           ),
// //                         ),
// //                       );
// //                     },
// //                     child: Container(
// //                       width: 123,
// //                       margin: const EdgeInsets.only(right: 12),
// //                       decoration: BoxDecoration(
// //                         color: Color(0xffE3E4F1),
// //                         borderRadius: BorderRadius.circular(10),
// //                       ),
// //                       child: Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           ClipRRect(
// //                             borderRadius: BorderRadius.circular(8),
// //                             child: Image.network(
// //                               'https://img.youtube.com/vi/$videoId/0.jpg',
// //                               height: 100,
// //                               width: 123,
// //                               fit: BoxFit.fill,
// //                               errorBuilder: (context, error, stackTrace) {
// //                                 return Container(
// //                                   height: 100,
// //                                   width: 123,
// //                                   color: Color(0xffE3E4F1),
// //                                   child: const Icon(Icons.error,
// //                                       color: Colors.black),
// //                                 );
// //                               },
// //                             ),
// //                           ),
// //                           const SizedBox(height: 9),
// //                           Padding(
// //                             padding:
// //                             const EdgeInsets.only(left: 4.0, right: 4.0),
// //                             child: Row(
// //                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                               children: [
// //                                 IconButton(
// //                                   icon: const Icon(Icons.info_outline,
// //                                       size: 20, color: Color(0xff7379BA)),
// //                                   onPressed: _showVideoInfo,
// //                                 ),
// //                                 IconButton(
// //                                   onPressed: () {
// //
// //                                     Navigator.push(context, MaterialPageRoute(builder: (context) =>
// //                                         ContentScreen()));
// //                                   },
// //                                   icon: const Icon(Icons.more_vert,
// //                                       size: 20, color: Color(0xff7379BA)),
// //                                 ),
// //                               ],
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                   ),
// //                 );
// //               },
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   void _showVideoInfo() {
// //     showDialog(
// //       context: context,
// //       builder: (context) {
// //         return AlertDialog(
// //           backgroundColor: Colors.white,
// //           title:
// //           const Text('Video Info', style: TextStyle(color: Colors.black)),
// //           content: const Text(
// //             'This is the video information. You can add details like title, description, duration, etc.',
// //             style: TextStyle(color: Colors.black),
// //           ),
// //           actions: [
// //             TextButton(
// //               onPressed: () => Navigator.pop(context),
// //               child: const Text('Close'),
// //             ),
// //           ],
// //         );
// //       },
// //     );
// //   }
// //
// // }
//
// class Anime extends StatefulWidget {
//
//   final List<Movie> movies;
//   final String title;
//
//
//
//   Anime({super.key,  required this.movies ,
//     required this.title
//   });
//
//   @override
//   State<Anime> createState() => _AnimeState();
// }
//
// class _AnimeState extends State<Anime> {
//
//
//   TextEditingController _searchController = TextEditingController();
//   List<Movie> _filteredMovies = [];
//
//   @override
//   void initState() {
//     super.initState();
//     _filteredMovies = widget.movies;
//   }
//
//   void _filterBooks(String query) {
//     setState(() {
//       _filteredMovies = widget.movies
//           .where((book) => book.title.toLowerCase().contains(query.toLowerCase()))
//           .toList();
//     });
//   }
//
//   String extractYoutubeId(String url) {
//     RegExp regExp = RegExp(
//       r'^.*(?:(?:youtu\.be\/|v\/|vi\/|u\/\w\/|embed\/)|(?:(?:watch)?\?v(?:i)?=|\&v(?:i)?=))([^#\&\?]*).*',
//       caseSensitive: false,
//     );
//     Match? match = regExp.firstMatch(url);
//     return match != null && match.group(1) != null ? match.group(1)! : url;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//
//
//           Expanded(
//             child: ListView.builder(
//               padding: const EdgeInsets.all(8),
//               itemCount: _filteredMovies.length,
//               itemBuilder: (context, index) {
//                 final movie = _filteredMovies[index];
//                 return Container(
//                   margin: const EdgeInsets.only(bottom: 12),
//                   decoration: BoxDecoration(
//                     color: const Color(0xffEBEBF5),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Material(
//                     color: Colors.transparent,
//                     child: InkWell(
//                       borderRadius: BorderRadius.circular(10),
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => MovieDetailScreen(
//                               movie: movie,
//                             ),
//                           ),
//                         );
//                       },
//                       child: Padding(
//                         padding: const EdgeInsets.all(12),
//                         child: Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Container(
//                               width: 180,
//                               height: 120,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(8),
//                                 image: DecorationImage(
//                                   image: NetworkImage(
//                                     'https://img.youtube.com/vi/${extractYoutubeId(movie.youtubeVideoId)}/0.jpg',
//                                   ),
//                                   fit: BoxFit.fill,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(width: 16),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     movie.title,
//                                     maxLines: 1,
//                                     overflow: TextOverflow.ellipsis,
//                                     style: const TextStyle(
//                                       fontSize: 18,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 8),
//                                   Text(
//                                     'Dir: ${movie.director}',
//                                     maxLines: 1,
//                                     overflow: TextOverflow.ellipsis,
//                                     style: TextStyle(
//                                       fontSize: 14,
//                                       color: Colors.grey[700],
//                                     ),
//                                   ),
//                                   Text(
//                                     'Writer: ${movie.writer}',
//                                     maxLines: 1,
//                                     overflow: TextOverflow.ellipsis,
//                                     style: TextStyle(
//                                       fontSize: 14,
//                                       color: Colors.grey[700],
//                                     ),
//                                   ),
//                                   Text(
//                                     'Languages: ${movie.languages.join(', ')}',
//                                     maxLines: 1,
//                                     overflow: TextOverflow.ellipsis,
//                                     style: TextStyle(
//                                       fontSize: 14,
//                                       color: Colors.grey[700],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//           SizedBox(height : 66),
//         ],
//       ),
//     );
//   }
// }
