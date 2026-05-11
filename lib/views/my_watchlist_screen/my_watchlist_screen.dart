import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../../model/movies_model_class.dart';
import '../../model/shorts_model_class.dart';
import '../../widgets/action_button.dart';
import '../content_detail_info_screen/content_detail_info_screen.dart';
import '../detai_movie_screen_vindie.dart';

import '../welcome_screen/movie_details.dart';



class MyWatchlistScreen extends StatefulWidget {
  const MyWatchlistScreen({
    super.key,

  });

  @override
  State<MyWatchlistScreen> createState() => _MyWatchlistScreenState();
}

class _MyWatchlistScreenState extends State<MyWatchlistScreen> {
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  List<Movie> _searchResults = [];
  List<Movie> _allMovies = [];
  late List<YoutubePlayerController> _featuredControllers;
  late PageController _pageController;
  late List<bool> _isPlayingList;
  bool _isPlayerReady = false;
  int _currentFeaturedIndex = 0;

  bool _isSearchingWatchlist = false;



  void _performSearch(String query) {
    setState(() {
      if (query.isEmpty) {
        _searchResults.clear();
        _isSearchingWatchlist = false;
      } else {
        _searchResults = featuredMovies
            .where((movie) =>
            movie.title.toLowerCase().contains(query.toLowerCase()))
            .toList();
        _isSearchingWatchlist = true;
      }
    });
  }



  final List<String> featuredVideos = [
    'https://www.youtube.com/watch?v=31LZeMC5l3o',
    'https://www.youtube.com/watch?v=7pMcMp8yAek',
    'https://www.youtube.com/watch?v=S0RqHzm1r5E',
    'https://www.youtube.com/watch?v=I6dFAgSTsE0',
  ];
  final List<Movie> movies = [
    Movie(
        title: 'Angelina Jolie - Scarlett Johansson : THE SPY | NEW Action Movie 2025 | 4K Ultra',
        youtubeVideoId: 'https://youtu.be/-wnAtX1a9dE?si=1c-jnHexJfJ0DbND',
        introduction: 'When the menace known as the Joker emerges...',
        cast: ['Christian Bale', 'Heath Ledger'],
        director: 'Christopher Nolan',
        writer: 'Jonathan Nolan',
        imdbRating: '9.0',
        duration: '2h 32m',
        releaseDate: '2008-07-18',
        genres: ['Action', 'Crime', 'Drama'],
        languages: ['English', 'Mandarin'],
        subtitles: ['English', 'Spanish'],
        tags: ['IMAX', '4K', 'Dolby'],
        trailers: [
          'https://www.youtube.com/watch?v=LIF5BnugxYM',
          'https://www.youtube.com/watch?v=dX8cybX7dSs'
        ],
        seasons: [
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
        ],
        episodes: [
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
    Movie(
        title: 'Hera Pheri 3 Full Comedy Movie | Akshay Kumar Best Comedy',
        youtubeVideoId: 'https://youtu.be/taVWqbckO8k?si=xGelNPF024Nx-xb6',
        introduction:
        "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
        cast: ['Christian Bale', 'Heath Ledger'],
        director: 'Mehmat Bozdagh',
        writer: 'Mehmat Bozdagh',
        imdbRating: '9.0',
        duration: '1h 34m',
        releaseDate: '2008-07-2021',
        genres: ['Action', 'Crime', 'Drama'],
        languages: ['English', 'Urdu'],
        subtitles: ['English', 'Urdu', 'Turkey'],
        tags: ['IMAX', '4K', 'Dolby'],
        trailers: [
          'https://www.youtube.com/watch?v=LIF5BnugxYM',
          'https://www.youtube.com/watch?v=dX8cybX7dSs'
        ],
        seasons: [
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
        ],
        episodes: [
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
    Movie(
        title: 'Lost In Love',
        youtubeVideoId: 'https://www.youtube.com/watch?v=PMeHdc25BGE',
        introduction:
        "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
        cast: ['Christian Bale', 'Heath Ledger'],
        director: 'Mehmat Bozdagh',
        writer: 'Mehmat Bozdagh',
        imdbRating: '9.0',
        duration: '1h 34m',
        releaseDate: '2008-07-2021',
        genres: ['Action', 'Crime', 'Drama'],
        languages: ['English', 'Urdu'],
        subtitles: ['English', 'Urdu', 'Turkey'],
        tags: ['IMAX', '4K', 'Dolby'],
        trailers: [
          'https://www.youtube.com/watch?v=LIF5BnugxYM',
          'https://www.youtube.com/watch?v=dX8cybX7dSs'
        ],
        seasons: [
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
        ],
        episodes: [
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
    Movie(
        title: 'WAR 2 | Official Trailer | Hrithik Roshan | NTR | Kiara Advani ',
        youtubeVideoId: 'https://youtu.be/mjBym9uKth4?si=b4XatQaWOfvmC21i',
        introduction:
        "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
        cast: ['Christian Bale', 'Heath Ledger'],
        director: 'Mehmat Bozdagh',
        writer: 'Mehmat Bozdagh',
        imdbRating: '9.0',
        duration: '1h 34m',
        releaseDate: '2008-07-2021',
        genres: ['Action', 'Crime', 'Drama'],
        languages: ['English', 'Urdu'],
        subtitles: ['English', 'Urdu', 'Turkey'],
        tags: ['IMAX', '4K', 'Dolby'],
        trailers: [
          'https://www.youtube.com/watch?v=LIF5BnugxYM',
          'https://www.youtube.com/watch?v=dX8cybX7dSs'
        ],
        seasons: [
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
        ],
        episodes: [
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
    Movie(
        title: 'Always A Winner | Full Movie | A Dave Christiano Film | Do unto others...',
        youtubeVideoId: 'https://youtu.be/gUOIa70i6XU?si=CAQdAgJkjGbJ8o7m',
        introduction:
        "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
        cast: ['Christian Bale', 'Heath Ledger'],
        director: 'Mehmat Bozdagh',
        writer: 'Mehmat Bozdagh',
        imdbRating: '9.0',
        duration: '1h 34m',
        releaseDate: '2008-07-2021',
        genres: ['Action', 'Crime', 'Drama'],
        languages: ['English', 'Urdu'],
        subtitles: ['English', 'Urdu', 'Turkey'],
        tags: ['IMAX', '4K', 'Dolby'],
        trailers: [
          'https://www.youtube.com/watch?v=LIF5BnugxYM',
          'https://www.youtube.com/watch?v=dX8cybX7dSs'
        ],
        seasons: [
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
        ],
        episodes: [
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),

  ];
  final List<Movie> featuredMovies = [
    Movie(
        title: 'SOS',
        youtubeVideoId: 'https://youtu.be/jwErAY9QjMA?si=2j8lXPb62TBnsu0s',
        introduction: 'When the menace known as the Joker emerges...',
        cast: ['Christian Bale', 'Heath Ledger'],
        director: 'Christopher Nolan',
        writer: 'Jonathan Nolan',
        imdbRating: '9.0',
        duration: '2h 32m',
        releaseDate: '2008-07-18',
        genres: ['Action', 'Crime', 'Drama'],
        languages: ['English', 'Mandarin'],
        subtitles: ['English', 'Spanish'],
        tags: ['IMAX', '4K', 'Dolby'],
        trailers: [
          'https://www.youtube.com/watch?v=LIF5BnugxYM',
          'https://www.youtube.com/watch?v=dX8cybX7dSs'
        ],
        seasons: [
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
        ],
        episodes: [
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
    Movie(
        title: 'Rich Man Mocks Mom & Son | @DramatizeMe',
        youtubeVideoId: 'https://youtu.be/Lx6gv0zBN8M?si=xb7pL4TrTNa53AF9',
        introduction: 'When the menace known as the Joker emerges...',
        cast: ['Christian Bale', 'Heath Ledger'],
        director: 'Christopher Nolan',
        writer: 'Jonathan Nolan',
        imdbRating: '9.0',
        duration: '2h 32m',
        releaseDate: '2008-07-18',
        genres: ['Action', 'Crime', 'Drama'],
        languages: ['English', 'Mandarin'],
        subtitles: ['English', 'Spanish'],
        tags: ['IMAX', '4K', 'Dolby'],
        trailers: [
          'https://www.youtube.com/watch?v=LIF5BnugxYM',
          'https://www.youtube.com/watch?v=dX8cybX7dSs'
        ],
        seasons: [
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
        ],
        episodes: [
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
    Movie(
        title: 'SENSITIVE MATTER (Episode 1) ♥ TOP ROMANTIC MOVIES',
        youtubeVideoId: 'https://youtu.be/ljx7ETuOJmM?si=tAtg6zNKJI4YFux9',
        introduction: 'When the menace known as the Joker emerges...',
        cast: ['Christian Bale', 'Heath Ledger'],
        director: 'Christopher Nolan',
        writer: 'Jonathan Nolan',
        imdbRating: '9.0',
        duration: '2h 32m',
        releaseDate: '2008-07-18',
        genres: ['Action', 'Crime', 'Drama'],
        languages: ['English', 'Mandarin'],
        subtitles: ['English', 'Spanish'],
        tags: ['IMAX', '4K', 'Dolby'],
        trailers: [
          'https://www.youtube.com/watch?v=LIF5BnugxYM',
          'https://www.youtube.com/watch?v=dX8cybX7dSs'
        ],
        seasons: [
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
        ],
        episodes: [
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
    Movie(
        title: 'The Lady of Heaven | Best Action Drama Movie In English | Full HD',
        youtubeVideoId: 'https://youtu.be/bc9q__VbYL4?si=77-JfN9gD50dNDXW',
        introduction: 'When the menace known as the Joker emerges...',
        cast: ['Christian Bale', 'Heath Ledger'],
        director: 'Christopher Nolan',
        writer: 'Jonathan Nolan',
        imdbRating: '9.0',
        duration: '2h 32m',
        releaseDate: '2008-07-18',
        genres: ['Action', 'Crime', 'Drama'],
        languages: ['English', 'Mandarin'],
        subtitles: ['English', 'Spanish'],
        tags: ['IMAX', '4K', 'Dolby'],
        trailers: [
          'https://www.youtube.com/watch?v=LIF5BnugxYM',
          'https://www.youtube.com/watch?v=dX8cybX7dSs'
        ],
        seasons: [
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
        ],
        episodes: [
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
    Movie(
        title: 'SEASON 1 EPISODE 1 - Ren: The Girl with the Mark',
        youtubeVideoId: 'https://youtu.be/DwXrfN_-GuE?si=511zVzNZwTvomIJ4',
        introduction: 'When the menace known as the Joker emerges...',
        cast: ['Christian Bale', 'Heath Ledger'],
        director: 'Christopher Nolan',
        writer: 'Jonathan Nolan',
        imdbRating: '9.0',
        duration: '2h 32m',
        releaseDate: '2008-07-18',
        genres: ['Action', 'Crime', 'Drama'],
        languages: ['English', 'Mandarin'],
        subtitles: ['English', 'Spanish'],
        tags: ['IMAX', '4K', 'Dolby'],
        trailers: [
          'https://www.youtube.com/watch?v=LIF5BnugxYM',
          'https://www.youtube.com/watch?v=dX8cybX7dSs'
        ],
        seasons: [
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
        ],
        episodes: [
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
    Movie(
        title: 'Since I Met U EP01 | She mistook him for her crush and kissed him | Fresh Drama Pro',
        youtubeVideoId: 'https://youtu.be/4J3UrDSNAQk?si=wu55q4Jf0zIiAYC7',
        introduction: 'When the menace known as the Joker emerges...',
        cast: ['Christian Bale', 'Heath Ledger'],
        director: 'Christopher Nolan',
        writer: 'Jonathan Nolan',
        imdbRating: '9.0',
        duration: '2h 32m',
        releaseDate: '2008-07-18',
        genres: ['Action', 'Crime', 'Drama'],
        languages: ['English', 'Mandarin'],
        subtitles: ['English', 'Spanish'],
        tags: ['IMAX', '4K', 'Dolby'],
        trailers: [
          'https://www.youtube.com/watch?v=LIF5BnugxYM',
          'https://www.youtube.com/watch?v=dX8cybX7dSs'
        ],
        seasons: [
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
        ],
        episodes: [
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
    Movie(
        title: '[English Dubbed] Top 9 Most Loved And Romantic Turkish Drama Series 2025',
        youtubeVideoId: 'https://youtu.be/TnRBEspHvCw?si=1dkke7LtEP_5uaWt',
        introduction: 'When the menace known as the Joker emerges...',
        cast: ['Christian Bale', 'Heath Ledger'],
        director: 'Christopher Nolan',
        writer: 'Jonathan Nolan',
        imdbRating: '9.0',
        duration: '2h 32m',
        releaseDate: '2008-07-18',
        genres: ['Action', 'Crime', 'Drama'],
        languages: ['English', 'Mandarin'],
        subtitles: ['English', 'Spanish'],
        tags: ['IMAX', '4K', 'Dolby'],
        trailers: [
          'https://www.youtube.com/watch?v=LIF5BnugxYM',
          'https://www.youtube.com/watch?v=dX8cybX7dSs'
        ],
        seasons: [
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
        ],
        episodes: [
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
    Movie(
        title: 'The Owl Woman : New Action Movie 2025 | Angelina Jolie | Full Movie | 4K Ultra',
        youtubeVideoId: 'https://youtu.be/dGiaysu3fzY?si=L2wCL-Y_eoa4LKE_',
        introduction:
        'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
        cast: ['Christian Bale', 'Heath Ledger'],
        director: 'Christopher Nolan',
        writer: 'Mehmat Bozdagh',
        imdbRating: '9.0',
        duration: '2h 32m',
        releaseDate: '2008-07-18',
        genres: ['Action', 'Crime', 'Drama'],
        languages: ['English', 'Mandarin'],
        subtitles: ['English', 'Spanish'],
        tags: ['IMAX', '4K', 'Dolby'],
        trailers: [
          'https://www.youtube.com/watch?v=LIF5BnugxYM',
          'https://www.youtube.com/watch?v=dX8cybX7dSs'
        ],
        seasons: [
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
        ],
        episodes: [
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
    Movie(
        title: 'The Game Changer',
        youtubeVideoId:
        'https://youtu.be/JKe3BRyWU4U?si=d-T9P3Zqzf3QkQ36',
        introduction:
        'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
        cast: ['Christian Bale', 'Heath Ledger'],
        director: 'Mehmat Bozdagh',
        writer: 'Mehmat Bozdagh',
        imdbRating: '9.0',
        duration: '2h 32m',
        releaseDate: '2008-07-18',
        genres: ['Action', 'Crime', 'Drama'],
        languages: ['English', 'Mandarin'],
        subtitles: ['English', 'Spanish'],
        tags: ['IMAX', '4K', 'Dolby'],
        trailers: [
          'https://www.youtube.com/watch?v=LIF5BnugxYM',
          'https://www.youtube.com/watch?v=dX8cybX7dSs'
        ],
        seasons: [
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
        ],
        episodes: [
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
    Movie(
        title: 'Mera Intkam Dekhegi - Shaadi Mein Zaroor Aana Full Movie With English Subtitle - Rajkumar Rao, Kriti',
        youtubeVideoId:
        'https://youtu.be/ow0u5RTaIwQ?si=yyjJcYrgFisvSChb',
        introduction:
        'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
        cast: ['Christian Bale', 'Heath Ledger'],
        director: 'Mehmat Bozdagh',
        writer: 'Mehmat Bozdagh',
        imdbRating: '9.0',
        duration: '2h 32m',
        releaseDate: '2008-07-18',
        genres: ['Action', 'Crime', 'Drama'],
        languages: ['English', 'Mandarin'],
        subtitles: ['English', 'Spanish'],
        tags: ['IMAX', '4K', 'Dolby'],
        trailers: [
          'https://www.youtube.com/watch?v=LIF5BnugxYM',
          'https://www.youtube.com/watch?v=dX8cybX7dSs'
        ],
        seasons: [
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
        ],
        episodes: [
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
    Movie(
        title: 'Sarbjit (Full Movie): Randeep Hooda | Aishwarya Rai Bachchan | Richa Chadda | Bhushan Kumar',
        youtubeVideoId:
        'https://youtu.be/UUsgZEySv5k?si=O1iv41vq0igzReow',
        introduction:
        'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
        cast: ['Christian Bale', 'Heath Ledger'],
        director: 'Mehmat Bozdagh',
        writer: 'Mehmat Bozdagh',
        imdbRating: '9.0',
        duration: '2h 32m',
        releaseDate: '2008-07-18',
        genres: ['Action', 'Crime', 'Drama'],
        languages: ['English', 'Mandarin'],
        subtitles: ['English', 'Spanish'],
        tags: ['IMAX', '4K', 'Dolby'],
        trailers: [
          'https://www.youtube.com/watch?v=LIF5BnugxYM',
          'https://www.youtube.com/watch?v=dX8cybX7dSs'
        ],
        seasons: [
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
        ],
        episodes: [
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
    Movie(
        title: 'Mary 2025',
        youtubeVideoId: 'https://youtu.be/bQAABhezG6I?si=BSEz0WqOmJ5YkDSl',
        introduction:
        'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
        cast: ['Christian Bale', 'Heath Ledger'],
        director: 'Christopher Nolan',
        writer: 'Mehmat Bozdagh',
        imdbRating: '9.0',
        duration: '2h 32m',
        releaseDate: '2008-07-18',
        genres: ['Action', 'Crime', 'Drama'],
        languages: ['English', 'Mandarin'],
        subtitles: ['English', 'Spanish'],
        tags: ['IMAX', '4K', 'Dolby'],
        trailers: [
          'https://www.youtube.com/watch?v=LIF5BnugxYM',
          'https://www.youtube.com/watch?v=dX8cybX7dSs'
        ],
        seasons: [
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
        ],
        episodes: [
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
  ];



  @override
  void initState() {
    super.initState();

    _isPlayingList = List.generate(featuredVideos.length, (_) => false);
    _allMovies = [...movies, ...featuredMovies, ];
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

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading:GestureDetector(
          onTap: (){
            Navigator.pop(context);
          },
          child: Padding(
            padding: const EdgeInsets.only(left: 9.0),
            child: Container(
              padding: EdgeInsets.all(14),
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: Color(0xffE3E4F1),
              ),
              child: Center(
                child: Icon(
                  Icons.arrow_back,
                  size: 26,
                  color: Color(0xff2C2D54),
                ),
              ),
            ),
          ),
        ),
        title:  Text("My Watchlist" , style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700,
        color: Color(0xff2C2D54)),),
        centerTitle: true,

      ),
      body:  _isSearching
          ? _buildSearchResults()
          : SingleChildScrollView(
            child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
            _getBody(context),

                    ],
                  ),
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
            height: 159,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: movies.length,
              itemBuilder: (context, index) {
                final movie = movies[index];
                final videoId = _extractVideoId(movie.youtubeVideoId) ?? '';

                return GestureDetector(
                  onTap: () async {
                    final indexInFeatured = featuredVideos
                        .indexWhere((url) => _extractVideoId(url) == videoId);
                    if (indexInFeatured != -1) {
                      for (var controller in _featuredControllers) {
                        controller.pause();
                      }

                      await _pageController.animateToPage(
                        indexInFeatured,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );

                      await Future.delayed(Duration(milliseconds: 300));
                      final controller = _featuredControllers[indexInFeatured];
                      controller.load(videoId);

                      Future.delayed(const Duration(milliseconds: 200), () {
                        controller.play();
                      });

                      setState(() {
                        _currentFeaturedIndex = indexInFeatured;
                      });
                    }
                  },
                  child: GestureDetector(
                    onTap: () {
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(
                      //     builder: (_) => MovieDetailScreen(
                      //       movie: movie,
                      //     ),
                      //   ),
                      // );
                    },
                    child: Container(
                      width: 123,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: Color(0xffE3E4F1),
                        borderRadius: BorderRadius.circular(0),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(0),
                            child: Image.network(
                              'https://img.youtube.com/vi/$videoId/0.jpg',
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
                          const SizedBox(height: 9),
                          Padding(
                            padding:
                            const EdgeInsets.only(left: 4.0, right: 4.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.info_outline,
                                      size: 20, color: Color(0xff7379BA)),
                                  onPressed: _showVideoInfo,
                                ),
                                IconButton(
                                  onPressed: () {},
                                  icon: const Icon(Icons.more_vert,
                                      size: 20, color: Color(0xff7379BA)),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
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



  Widget _getBody(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(width: 1, color: Color(0xffE3E4F1)),
                borderRadius: BorderRadius.circular(14),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: _performSearch,
                decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding:
                    EdgeInsets.symmetric(horizontal: 9, vertical: 14),
                    prefixIcon: SizedBox(
                      width: 40, // extra width to allow padding internally
                      height: 40,
                      child: Center(
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: Image.asset(
                            "assets/images/search-normal.png",
                            fit: BoxFit.contain,
                            color: Color(0xff2C2D54),
                          ),
                        ),
                      ),
                    ),
                    hintText: 'Search from watchlist',
                    hintStyle: TextStyle(color: Color(0xff6B7F94))),
              ),
            ),
          ),
          _buildSection(
              title: 'History',
              movies: movies,
              seeAll: () {
                // Navigator.push(
                //     context,
                //     MaterialPageRoute(
                //         builder: (context) => MovieListScreen(
                //           movies : movies,
                //           title: 'History',
                //         )));
              }),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'My Watchlist',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Color(0xff7379BA),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(
                        //     builder: (context) => MovieListScreen(
                        //       movies: featuredMovies,
                        //       title: 'My Watchlist',
                        //
                        //     ),
                        //   ),
                        // );
                      },
                      child: Text('See All' , style: TextStyle(color: Color(0xff7379BA)),),
                    ),
                  ],
                ),

                GridView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: _isSearchingWatchlist
                      ? _searchResults.length
                      : featuredMovies.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 0.68,
                  ),
                  itemBuilder: (context, index) {
                    final movie = _isSearchingWatchlist
                        ? _searchResults[index]
                        : featuredMovies[index];
                    final videoId = _extractVideoId(movie.youtubeVideoId) ?? '';

                    return Stack(
                      children: [
                        GestureDetector(
                          onTap: () {
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //     builder: (_) => MovieDetailScreen(
                            //       movie: movie,
                            //     ),
                            //   ),
                            // );
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              'https://img.youtube.com/vi/$videoId/0.jpg',
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.fill,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Colors.grey[300],
                                  child: Icon(Icons.error),
                                );
                              },
                            ),
                          ),
                        ),

                      ],
                    );
                  },
                ),

              ],
            ),
          ),

          const SizedBox(height: 75),
        ],
      ),
    );
  }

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
          if (_searchResults.isEmpty)
            Center(
              child: Text(
                _searchController.text.isEmpty
                    ? 'Start typing to search'
                    : 'No results found',
                style: TextStyle(color: Colors.grey),
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio:
                1, // Is ko zyada krny sy height km ho gi 1 ka mtlb hy hitni height hy
                //itni hi width hy
              ),
              itemCount: _searchResults.length,
              itemBuilder: (context, index) {
                final movie = _searchResults[index];
                final videoId = _extractVideoId(movie.youtubeVideoId) ?? '';
                return GestureDetector(
                  onTap: () {
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (_) => MovieDetailScreen(
                    //       movie: movie,
                    //     ),
                    //   ),
                    // );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xffF5F5F5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min, // Add this line
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            'https://img.youtube.com/vi/$videoId/0.jpg',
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
                            bottom: 5, // Set bottom padding to 5px
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min, // Add this line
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
                                movie.director,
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
              },
            ),
        ],
      ),
    );
  }
  void _showVideoInfo() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title:
          const Text('Video Info', style: TextStyle(color: Colors.black)),
          content: const Text(
            'This is the video information. You can add details like title, description, duration, etc.',
            style: TextStyle(color: Colors.black),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }
}
