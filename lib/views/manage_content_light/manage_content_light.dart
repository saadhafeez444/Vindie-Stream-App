import 'package:flutter/material.dart';

import '../../model/movies_model_class.dart';

import '../../widgets/action_button.dart';
import '../upload_book_screen/upload_book_screen.dart';
import '../upload_movie_screen/upload_movie_screen.dart';
import '../upload_series_screen/upload_series_screen.dart';
import '../upload_short_screen/upload_short_screen.dart';
import 'manage_content_widget.dart';
class ManageContentLight extends StatefulWidget {
  const ManageContentLight({super.key});

  @override
  State<ManageContentLight> createState() => _ManageContentLightState();
}

class _ManageContentLightState extends State<ManageContentLight> {
  final List<Movie> allList = [
    Movie(
        title: 'Where is my home',
        youtubeVideoId: 'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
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
          'https://youtu.be/nh1IPE_Liw4?si=zKRE2stazV5QXyBR',
          'https://youtu.be/waUShk892io?si=_TiVpy3PxoxomD-7',
          'https://youtu.be/Iy-6jmQCcrI?si=Oh8IuWIr2syoNScp',
          'https://youtu.be/Kw69V-XbV74?si=pVAN3mWaN_Iw_E8_'
        ],
        seasons: [
          'https://youtu.be/XnKSX-v3ADE?si=CtSZvKoMyiJsbj56',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://youtu.be/6M191qGTZA4?si=2hdvcjRyVXFY8ZuX',
          'https://youtu.be/JqboDRLIpQM?si=pv_mvliyumJATPRT',
          'https://youtu.be/HczCus7E2GM?si=Y88T9H5Mf9AlgaKI'
        ],
        episodes: [
          'https://youtu.be/JbrWQTv37qA?si=3EgeASLNwxtIVtgk',
          'https://youtu.be/htwtV6qsSVo?si=UqnKk8jkm4NmbKIV',
          'https://youtu.be/gyOFdkWx7j0?si=_0rq_bcdl2tQ4127',
          'https://youtu.be/KBHWaEnsv0w?si=5IcBhObClNu_JACF',
          'https://youtu.be/gUOIa70i6XU?si=zmSMHP22ggouCoMm',
          'https://youtu.be/nh1IPE_Liw4?si=zKRE2stazV5QXyBR',
          'https://youtu.be/4J3UrDSNAQk?si=FJ0k3B27k7EO4bJI',
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
    Movie(
        title: 'Korolous Osman Season 1 Episode 2',
        youtubeVideoId: 'https://www.youtube.com/shorts/GP6shel43f4',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/CXvIFMyH3UU',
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
        title: 'Korolous Osman Season 1 Episode 3',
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
        title: 'Korolous Osman Season 1 Episode 4',
        youtubeVideoId: 'https://www.youtube.com/shorts/taE90G91Goc',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/N86_x2Y-peI',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/0LayEaRV7m0',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/EqNhiaR0neo',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/x8Mg4Zws71Y',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/sgP0p1zEnWU',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/THmLLQNflG0',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/CXvIFMyH3UU',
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
        title: 'Where is my home',
        youtubeVideoId: 'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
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
          'https://youtu.be/nh1IPE_Liw4?si=zKRE2stazV5QXyBR',
          'https://youtu.be/waUShk892io?si=_TiVpy3PxoxomD-7',
          'https://youtu.be/Iy-6jmQCcrI?si=Oh8IuWIr2syoNScp',
          'https://youtu.be/Kw69V-XbV74?si=pVAN3mWaN_Iw_E8_'
        ],
        seasons: [
          'https://youtu.be/XnKSX-v3ADE?si=CtSZvKoMyiJsbj56',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://youtu.be/6M191qGTZA4?si=2hdvcjRyVXFY8ZuX',
          'https://youtu.be/JqboDRLIpQM?si=pv_mvliyumJATPRT',
          'https://youtu.be/HczCus7E2GM?si=Y88T9H5Mf9AlgaKI'
        ],
        episodes: [
          'https://youtu.be/JbrWQTv37qA?si=3EgeASLNwxtIVtgk',
          'https://youtu.be/htwtV6qsSVo?si=UqnKk8jkm4NmbKIV',
          'https://youtu.be/gyOFdkWx7j0?si=_0rq_bcdl2tQ4127',
          'https://youtu.be/KBHWaEnsv0w?si=5IcBhObClNu_JACF',
          'https://youtu.be/gUOIa70i6XU?si=zmSMHP22ggouCoMm',
          'https://youtu.be/nh1IPE_Liw4?si=zKRE2stazV5QXyBR',
          'https://youtu.be/4J3UrDSNAQk?si=FJ0k3B27k7EO4bJI',
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
    Movie(
        title: 'Korolous Osman Season 1 Episode 2',
        youtubeVideoId: 'https://www.youtube.com/shorts/GP6shel43f4',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/CXvIFMyH3UU',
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
        title: 'Korolous Osman Season 1 Episode 3',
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
        title: 'Korolous Osman Season 1 Episode 4',
        youtubeVideoId: 'https://www.youtube.com/shorts/taE90G91Goc',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/N86_x2Y-peI',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/0LayEaRV7m0',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/EqNhiaR0neo',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/x8Mg4Zws71Y',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/sgP0p1zEnWU',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/THmLLQNflG0',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/CXvIFMyH3UU',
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
  final List<Movie> seriesList = [
    Movie(
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/x8Mg4Zws71Y',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/6Lq98s8TbKc',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/SQDGcBv5ls8',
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
        title: 'Where is my home',
        youtubeVideoId: 'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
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
          'https://youtu.be/nh1IPE_Liw4?si=zKRE2stazV5QXyBR',
          'https://youtu.be/waUShk892io?si=_TiVpy3PxoxomD-7',
          'https://youtu.be/Iy-6jmQCcrI?si=Oh8IuWIr2syoNScp',
          'https://youtu.be/Kw69V-XbV74?si=pVAN3mWaN_Iw_E8_'
        ],
        seasons: [
          'https://youtu.be/XnKSX-v3ADE?si=CtSZvKoMyiJsbj56',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://youtu.be/6M191qGTZA4?si=2hdvcjRyVXFY8ZuX',
          'https://youtu.be/JqboDRLIpQM?si=pv_mvliyumJATPRT',
          'https://youtu.be/HczCus7E2GM?si=Y88T9H5Mf9AlgaKI'
        ],
        episodes: [
          'https://youtu.be/JbrWQTv37qA?si=3EgeASLNwxtIVtgk',
          'https://youtu.be/htwtV6qsSVo?si=UqnKk8jkm4NmbKIV',
          'https://youtu.be/gyOFdkWx7j0?si=_0rq_bcdl2tQ4127',
          'https://youtu.be/KBHWaEnsv0w?si=5IcBhObClNu_JACF',
          'https://youtu.be/gUOIa70i6XU?si=zmSMHP22ggouCoMm',
          'https://youtu.be/nh1IPE_Liw4?si=zKRE2stazV5QXyBR',
          'https://youtu.be/4J3UrDSNAQk?si=FJ0k3B27k7EO4bJI',
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
    Movie(
        title: 'Korolous Osman Season 1 Episode 2',
        youtubeVideoId: 'https://www.youtube.com/shorts/GP6shel43f4',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/CXvIFMyH3UU',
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
  final List<Movie> moviesList = [
    Movie(
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/THmLLQNflG0',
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
        title: 'The Dark Knight',
        youtubeVideoId: 'https://www.youtube.com/shorts/JqvjGbZZ7BU',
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
        title: 'The Dark Knight',
        youtubeVideoId: 'https://www.youtube.com/shorts/J6MAr622i7A',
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
        title: 'The Dark Knight',
        youtubeVideoId: 'https://www.youtube.com/shorts/BovwUWDiT0E',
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
        title: 'Korolous Osman Season 1 Episode 2',
        youtubeVideoId: 'https://www.youtube.com/shorts/GP6shel43f4',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/x8Mg4Zws71Y',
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
  final List<Movie> shortsList = [
    Movie(
        title: 'Where is my home',
        youtubeVideoId: 'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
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
          'https://youtu.be/nh1IPE_Liw4?si=zKRE2stazV5QXyBR',
          'https://youtu.be/waUShk892io?si=_TiVpy3PxoxomD-7',
          'https://youtu.be/Iy-6jmQCcrI?si=Oh8IuWIr2syoNScp',
          'https://youtu.be/Kw69V-XbV74?si=pVAN3mWaN_Iw_E8_'
        ],
        seasons: [
          'https://youtu.be/XnKSX-v3ADE?si=CtSZvKoMyiJsbj56',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://youtu.be/6M191qGTZA4?si=2hdvcjRyVXFY8ZuX',
          'https://youtu.be/JqboDRLIpQM?si=pv_mvliyumJATPRT',
          'https://youtu.be/HczCus7E2GM?si=Y88T9H5Mf9AlgaKI'
        ],
        episodes: [
          'https://youtu.be/JbrWQTv37qA?si=3EgeASLNwxtIVtgk',
          'https://youtu.be/htwtV6qsSVo?si=UqnKk8jkm4NmbKIV',
          'https://youtu.be/gyOFdkWx7j0?si=_0rq_bcdl2tQ4127',
          'https://youtu.be/KBHWaEnsv0w?si=5IcBhObClNu_JACF',
          'https://youtu.be/gUOIa70i6XU?si=zmSMHP22ggouCoMm',
          'https://youtu.be/nh1IPE_Liw4?si=zKRE2stazV5QXyBR',
          'https://youtu.be/4J3UrDSNAQk?si=FJ0k3B27k7EO4bJI',
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
    Movie(
        title: 'Korolous Osman Season 1 Episode 2',
        youtubeVideoId: 'https://www.youtube.com/shorts/GP6shel43f4',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/THmLLQNflG0',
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
        title: 'Korolous Osman Season 1 Episode 3',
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
        title: 'Korolous Osman Season 1 Episode 4',
        youtubeVideoId: 'https://www.youtube.com/shorts/taE90G91Goc',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/N86_x2Y-peI',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/0LayEaRV7m0',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/EqNhiaR0neo',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/x8Mg4Zws71Y',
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
  final List<Movie> booksList = [
    Movie(
        title: 'Where is my home',
        youtubeVideoId: 'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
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
          'https://youtu.be/nh1IPE_Liw4?si=zKRE2stazV5QXyBR',
          'https://youtu.be/waUShk892io?si=_TiVpy3PxoxomD-7',
          'https://youtu.be/Iy-6jmQCcrI?si=Oh8IuWIr2syoNScp',
          'https://youtu.be/Kw69V-XbV74?si=pVAN3mWaN_Iw_E8_'
        ],
        seasons: [
          'https://youtu.be/XnKSX-v3ADE?si=CtSZvKoMyiJsbj56',
          'https://www.youtube.com/watch?v=2gI7M8YWBfM',
          'https://www.youtube.com/watch?v=7x5jfsZLDVo',
          'https://youtu.be/6M191qGTZA4?si=2hdvcjRyVXFY8ZuX',
          'https://youtu.be/JqboDRLIpQM?si=pv_mvliyumJATPRT',
          'https://youtu.be/HczCus7E2GM?si=Y88T9H5Mf9AlgaKI'
        ],
        episodes: [
          'https://youtu.be/JbrWQTv37qA?si=3EgeASLNwxtIVtgk',
          'https://youtu.be/htwtV6qsSVo?si=UqnKk8jkm4NmbKIV',
          'https://youtu.be/gyOFdkWx7j0?si=_0rq_bcdl2tQ4127',
          'https://youtu.be/KBHWaEnsv0w?si=5IcBhObClNu_JACF',
          'https://youtu.be/gUOIa70i6XU?si=zmSMHP22ggouCoMm',
          'https://youtu.be/nh1IPE_Liw4?si=zKRE2stazV5QXyBR',
          'https://youtu.be/4J3UrDSNAQk?si=FJ0k3B27k7EO4bJI',
          'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
          'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
        ]),
    Movie(
        title: 'Korolous Osman Season 1 Episode 2',
        youtubeVideoId: 'https://www.youtube.com/shorts/GP6shel43f4',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/CXvIFMyH3UU',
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
        title: 'Korolous Osman Season 1 Episode 3',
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
        title: 'Korolous Osman Season 1 Episode 4',
        youtubeVideoId: 'https://www.youtube.com/shorts/taE90G91Goc',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/N86_x2Y-peI',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/0LayEaRV7m0',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/EqNhiaR0neo',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/x8Mg4Zws71Y',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/sgP0p1zEnWU',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/THmLLQNflG0',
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
        title: 'Korolous Osman Season 1 Episode 5',
        youtubeVideoId:
        'https://www.youtube.com/shorts/CXvIFMyH3UU',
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



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        color: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: CustomActionButton(
                text: "Upload",
                iconAssetPath: 'assets/images/upload.png',
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                    ),
                    backgroundColor: Colors.white,
                    builder: (context) {
                      return Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListTile(
                                 trailing : Padding(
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
                            child: Image.asset(
                              'assets/images/cross.png',
                              width: 26,
                              height: 26,
                              color: Color(0xff2C2D54),
                            ),
                          ),
                        ),
                      ),
                              leading: const Text('Upload' , style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: Color(0xff2C2D54),
                              ),),
                              onTap: () {
                                Navigator.pop(context);

                              },
                            ),
                            Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 10.0),
                                child: Container(
                                  width: MediaQuery.of(context).size.width * 0.94,
                                  child: Divider(

                                    color: Color(0xff6B7F9426),
                                    height: 1,
                                  ),
                                ),
                              ),
                            ),
                            ListTile(

                              leading: const Text('Series' , style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff2C2D54),
                              ),),

                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => UploadSeriesScreen(seriesData: SeriesUploadData()),
                                    ),
                                  );
                                },

                            ),
                            ListTile(

                              leading: const Text('Movies' , style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff2C2D54),
                              ),),
                              onTap: () {
                                // Navigator.push(context, MaterialPageRoute(builder: (context) => UploadMovieScreen()));
                              },
                            ),
                            ListTile(
                              onTap : (){
                                Navigator.push(context, MaterialPageRoute(builder: (context) =>
                                UploadShortsScreen()
                                ));
                              },
                              title: const Text('(Shorts videos, Teaser, Trailers etc)' , style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff6B7F94)
                              ),),
                              leading: const Text('Shorts' , style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff2C2D54),
                              ),),


                            ),
                            ListTile(
                              title: const Text('(Books, Comics, Webtoon etc)' , style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff6B7F94)
                              ),),
                              leading: const Text('Books' , style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff2C2D54),
                              ),),



                                onTap: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (context) => UploadBookScreen()));

                              },
                            ),

                          ],
                        ),
                      );
                    },
                  );
                },
                width: MediaQuery.of(context).size.width * 0.91,

                textColor: Colors.white,
                fontSize: 16,
                height: 61,
              ),
            ),
            SizedBox(
              height: 7,
            )
          ],
        ),
      ),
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
                child: Image.asset(
                  'assets/images/arrow-left_3.png',

                  width: 26,
                  height: 26,
                  color: Color(0xff2C2D54),
                ),

              ),
            ),
          ),
        ),
        centerTitle: true,
        title: Text("Manage Content" , style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Color(0xff2C2D54),

        ),),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 15.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ManageContentWidget(
                isSearching: false,
                searchResults: [],
                movieCategoryMap: {
                  'All': allList,
                  'Series': seriesList,
                  'Movies': moviesList,
                  'Shorts': shortsList,
                  'Books': booksList,


                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
