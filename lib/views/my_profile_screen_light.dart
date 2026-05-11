import 'package:flutter/material.dart';
import 'package:vindie_stream/views/profile_screen/profile_screen_light.dart';
import 'package:vindie_stream/views/profile_screen/profile_screen_widget.dart';
import '../../model/movies_model_class.dart';
import '../../widgets/action_button.dart';
import '../../widgets/watch_list.dart';
import 'manage_content_light/manage_content_light.dart';

// class MyProfileScreenLight extends StatefulWidget {
//   const MyProfileScreenLight({super.key});
//
//   @override
//   State<MyProfileScreenLight> createState() => _MyProfileScreenLightState();
// }
//
// class _MyProfileScreenLightState extends State<MyProfileScreenLight> {
//   final List<Movie> seriesList = [
//     Movie(
//         title: 'Where is my home',
//         youtubeVideoId: 'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: [
//           'https://youtu.be/nh1IPE_Liw4?si=zKRE2stazV5QXyBR',
//           'https://youtu.be/waUShk892io?si=_TiVpy3PxoxomD-7',
//           'https://youtu.be/Iy-6jmQCcrI?si=Oh8IuWIr2syoNScp',
//           'https://youtu.be/Kw69V-XbV74?si=pVAN3mWaN_Iw_E8_'
//         ],
//         seasons: [
//           'https://youtu.be/XnKSX-v3ADE?si=CtSZvKoMyiJsbj56',
//           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//           'https://youtu.be/6M191qGTZA4?si=2hdvcjRyVXFY8ZuX',
//           'https://youtu.be/JqboDRLIpQM?si=pv_mvliyumJATPRT',
//           'https://youtu.be/HczCus7E2GM?si=Y88T9H5Mf9AlgaKI'
//         ],
//         episodes: [
//           'https://youtu.be/JbrWQTv37qA?si=3EgeASLNwxtIVtgk',
//           'https://youtu.be/htwtV6qsSVo?si=UqnKk8jkm4NmbKIV',
//           'https://youtu.be/gyOFdkWx7j0?si=_0rq_bcdl2tQ4127',
//           'https://youtu.be/KBHWaEnsv0w?si=5IcBhObClNu_JACF',
//           'https://youtu.be/gUOIa70i6XU?si=zmSMHP22ggouCoMm',
//           'https://youtu.be/nh1IPE_Liw4?si=zKRE2stazV5QXyBR',
//           'https://youtu.be/4J3UrDSNAQk?si=FJ0k3B27k7EO4bJI',
//           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//         ]),
//     Movie(
//         title: 'Korolous Osman Season 1 Episode 2',
//         youtubeVideoId: 'https://www.youtube.com/shorts/GP6shel43f4',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//         title: 'Korolous Osman Season 1 Episode 5',
//         youtubeVideoId:
//         'https://www.youtube.com/shorts/x8Mg4Zws71Y',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//         title: 'Korolous Osman Season 1 Episode 3',
//         youtubeVideoId: 'https://www.youtube.com/watch?v=PMeHdc25BGE',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//         title: 'Korolous Osman Season 1 Episode 4',
//         youtubeVideoId: 'https://www.youtube.com/shorts/taE90G91Goc',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//         title: 'Korolous Osman Season 1 Episode 5',
//         youtubeVideoId:
//         'https://www.youtube.com/shorts/N86_x2Y-peI',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//         title: 'Korolous Osman Season 1 Episode 5',
//         youtubeVideoId:
//         'https://www.youtube.com/shorts/0LayEaRV7m0',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//         title: 'Korolous Osman Season 1 Episode 5',
//         youtubeVideoId:
//         'https://www.youtube.com/shorts/EqNhiaR0neo',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//         title: 'Korolous Osman Season 1 Episode 5',
//         youtubeVideoId:
//         'https://www.youtube.com/shorts/x8Mg4Zws71Y',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//   final List<Movie> moviesList = [
//     Movie(
//         title: 'Korolous Osman Season 1 Episode 5',
//         youtubeVideoId:
//         'https://www.youtube.com/shorts/x8Mg4Zws71Y',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//         title: 'Korolous Osman Season 1 Episode 5',
//         youtubeVideoId:
//         'https://www.youtube.com/shorts/6Lq98s8TbKc',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//         title: 'Korolous Osman Season 1 Episode 5',
//         youtubeVideoId:
//         'https://www.youtube.com/shorts/SQDGcBv5ls8',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//         title: 'Where is my home',
//         youtubeVideoId: 'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: [
//           'https://youtu.be/nh1IPE_Liw4?si=zKRE2stazV5QXyBR',
//           'https://youtu.be/waUShk892io?si=_TiVpy3PxoxomD-7',
//           'https://youtu.be/Iy-6jmQCcrI?si=Oh8IuWIr2syoNScp',
//           'https://youtu.be/Kw69V-XbV74?si=pVAN3mWaN_Iw_E8_'
//         ],
//         seasons: [
//           'https://youtu.be/XnKSX-v3ADE?si=CtSZvKoMyiJsbj56',
//           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//           'https://youtu.be/6M191qGTZA4?si=2hdvcjRyVXFY8ZuX',
//           'https://youtu.be/JqboDRLIpQM?si=pv_mvliyumJATPRT',
//           'https://youtu.be/HczCus7E2GM?si=Y88T9H5Mf9AlgaKI'
//         ],
//         episodes: [
//           'https://youtu.be/JbrWQTv37qA?si=3EgeASLNwxtIVtgk',
//           'https://youtu.be/htwtV6qsSVo?si=UqnKk8jkm4NmbKIV',
//           'https://youtu.be/gyOFdkWx7j0?si=_0rq_bcdl2tQ4127',
//           'https://youtu.be/KBHWaEnsv0w?si=5IcBhObClNu_JACF',
//           'https://youtu.be/gUOIa70i6XU?si=zmSMHP22ggouCoMm',
//           'https://youtu.be/nh1IPE_Liw4?si=zKRE2stazV5QXyBR',
//           'https://youtu.be/4J3UrDSNAQk?si=FJ0k3B27k7EO4bJI',
//           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//         ]),
//     Movie(
//         title: 'Korolous Osman Season 1 Episode 2',
//         youtubeVideoId: 'https://www.youtube.com/shorts/GP6shel43f4',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//         title: 'Korolous Osman Season 1 Episode 5',
//         youtubeVideoId:
//         'https://www.youtube.com/shorts/x8Mg4Zws71Y',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//   final List<Movie> shortsList = [
//     Movie(
//         title: 'Korolous Osman Season 1 Episode 5',
//         youtubeVideoId:
//         'https://www.youtube.com/shorts/x8Mg4Zws71Y',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//         title: 'The Dark Knight',
//         youtubeVideoId: 'https://www.youtube.com/shorts/JqvjGbZZ7BU',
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
//         title: 'The Dark Knight',
//         youtubeVideoId: 'https://www.youtube.com/shorts/J6MAr622i7A',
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
//         title: 'The Dark Knight',
//         youtubeVideoId: 'https://www.youtube.com/shorts/BovwUWDiT0E',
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
//         title: 'Korolous Osman Season 1 Episode 2',
//         youtubeVideoId: 'https://www.youtube.com/shorts/GP6shel43f4',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//         title: 'Korolous Osman Season 1 Episode 5',
//         youtubeVideoId:
//         'https://www.youtube.com/shorts/EqNhiaR0neo',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//   final List<Movie> booksList = [
//     Movie(
//         title: 'Where is my home',
//         youtubeVideoId: 'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
//         tags: ['IMAX', '4K', 'Dolby'],
//         trailers: [
//           'https://youtu.be/nh1IPE_Liw4?si=zKRE2stazV5QXyBR',
//           'https://youtu.be/waUShk892io?si=_TiVpy3PxoxomD-7',
//           'https://youtu.be/Iy-6jmQCcrI?si=Oh8IuWIr2syoNScp',
//           'https://youtu.be/Kw69V-XbV74?si=pVAN3mWaN_Iw_E8_'
//         ],
//         seasons: [
//           'https://youtu.be/XnKSX-v3ADE?si=CtSZvKoMyiJsbj56',
//           'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//           'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//           'https://youtu.be/6M191qGTZA4?si=2hdvcjRyVXFY8ZuX',
//           'https://youtu.be/JqboDRLIpQM?si=pv_mvliyumJATPRT',
//           'https://youtu.be/HczCus7E2GM?si=Y88T9H5Mf9AlgaKI'
//         ],
//         episodes: [
//           'https://youtu.be/JbrWQTv37qA?si=3EgeASLNwxtIVtgk',
//           'https://youtu.be/htwtV6qsSVo?si=UqnKk8jkm4NmbKIV',
//           'https://youtu.be/gyOFdkWx7j0?si=_0rq_bcdl2tQ4127',
//           'https://youtu.be/KBHWaEnsv0w?si=5IcBhObClNu_JACF',
//           'https://youtu.be/gUOIa70i6XU?si=zmSMHP22ggouCoMm',
//           'https://youtu.be/nh1IPE_Liw4?si=zKRE2stazV5QXyBR',
//           'https://youtu.be/4J3UrDSNAQk?si=FJ0k3B27k7EO4bJI',
//           'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//           'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//         ]),
//     Movie(
//         title: 'Korolous Osman Season 1 Episode 2',
//         youtubeVideoId: 'https://www.youtube.com/shorts/GP6shel43f4',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//         title: 'Korolous Osman Season 1 Episode 5',
//         youtubeVideoId:
//         'https://www.youtube.com/shorts/x8Mg4Zws71Y',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//         title: 'Korolous Osman Season 1 Episode 3',
//         youtubeVideoId: 'https://www.youtube.com/watch?v=PMeHdc25BGE',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//         title: 'Korolous Osman Season 1 Episode 4',
//         youtubeVideoId: 'https://www.youtube.com/shorts/taE90G91Goc',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//         title: 'Korolous Osman Season 1 Episode 5',
//         youtubeVideoId:
//         'https://www.youtube.com/shorts/N86_x2Y-peI',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//         title: 'Korolous Osman Season 1 Episode 5',
//         youtubeVideoId:
//         'https://www.youtube.com/shorts/0LayEaRV7m0',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//         title: 'Korolous Osman Season 1 Episode 5',
//         youtubeVideoId:
//         'https://www.youtube.com/shorts/EqNhiaR0neo',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//         title: 'Korolous Osman Season 1 Episode 5',
//         youtubeVideoId:
//         'https://www.youtube.com/shorts/x8Mg4Zws71Y',
//         introduction:
//         "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//         cast: ['Christian Bale', 'Heath Ledger'],
//         director: 'Mehmat Bozdagh',
//         writer: 'Mehmat Bozdagh',
//         imdbRating: '9.0',
//         duration: '1h 34m',
//         releaseDate: '2008-07-2021',
//         genres: ['Action', 'Crime', 'Drama'],
//         languages: ['English', 'Urdu'],
//         subtitles: ['English', 'Urdu', 'Turkey'],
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
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         leading:GestureDetector(
//           onTap: (){
//             Navigator.pop(context);
//           },
//           child: Padding(
//             padding: const EdgeInsets.only(left: 9.0),
//             child: Container(
//               padding: EdgeInsets.all(14),
//               width: 52,
//               height: 52,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(14),
//                 color: Color(0xffE3E4F1),
//               ),
//               child: Center(
//                 child: Image.asset(
//                   'assets/images/arrow-left_3.png',
//                   width: 26,
//                   height: 26,
//                   color: Color(0xff2C2D54),
//                 ),
//               ),
//             ),
//           ),
//         ),
//         centerTitle: true,
//         title: Text("My Profile" , style: TextStyle(
//             fontSize: 22,
//             fontWeight: FontWeight.w700,
//             color: Color(0xff2C2D54)
//         ),),
//       ),
//       body: _getBody(context),
//     );
//   }
//   Widget _getBody(BuildContext context) {
//     return SingleChildScrollView(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Center(child: Image.asset('assets/images/Logo_center.png' , width: 150, height: 150,)),
//           SizedBox(height: 7,),
//           Center(
//             child: Text("Vindie Stream" , style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700 ,
//                 color: Color(0xff2C2D54)),),),
//           SizedBox(height: 7,),
//           Center(
//             child: Text("vindie.stream@gmail.com" , style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500 ,
//                 color: Color(0xff7379BA)),),),
//           SizedBox(height: 7,),
//           Center(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 24.0),
//               child: Text(
//                 textAlign: TextAlign.center,
//                 "Creative storyteller sharing my passion through movies, series, comics, and more. Join me on this journey and let's create something amazing together!" , style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400 ,
//                   color: Color(0xff7379BA)),),
//             ),),
//           SizedBox(height: 15),
//           Center(
//             child: CustomActionButton(
//               borderColor: Color(0xffE3E4F1),
//               borderWidth: 1.0,
//               text:  "Edit Profile" ,
//               textColor: Color(0xff2C2D54),
//               fontSize: 16,
//               width: MediaQuery.of(context).size.width * 0.91,
//               height: 39,
//               backgroundColor: Colors.white,
//               onPressed: (){},
//             ),
//           ),
//           SizedBox(height: 10,),
//           Center(
//             child: Container(
//               width: MediaQuery.of(context).size.width * 0.91,
//               child: WatchlistActionText(
//                 customItems: [
//                   WatchlistActionItem("subscribers", "965K"),
//                   WatchlistActionItem("Views", "1M"),
//                   WatchlistActionItem("Likes", "980K"),
//                   WatchlistActionItem("Shares", "12K"),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 10),
//
//           Center(
//             child: CustomActionButton(
//               text: "Manage Content",
//               onPressed: (){
//                 Navigator.push(context, MaterialPageRoute(builder: (context) => ManageContentLight()));
//               },
//               width: MediaQuery.of(context).size.width * 0.91,
//               textColor: Colors.white,
//               fontSize: 16,
//               height: 49,
//             ),
//           ),
//           SizedBox(height: 25,),
//           MovieTabGridView(
//             isSearching: false,
//             searchResults: [],
//             movieCategoryMap: {
//               'Series': seriesList,
//               'Movies': moviesList,
//               'Shorts': shortsList,
//               'Books': booksList,
//             },
//           ),
//
//         ],
//       ),
//     );
//   }
// }

// All necessary packages for the app.
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'dart:io';

// --------------------------------------------------------------------------
// Data Model for User Profile
// --------------------------------------------------------------------------

/// A data class to hold the user's profile information.


// --------------------------------------------------------------------------
// ProfileScreenLight (Simplified for Demonstration)
// --------------------------------------------------------------------------

/// This is a simplified version of a profile screen that shows how to
/// navigate to the update screen and handle the update callback.

// --------------------------------------------------------------------------
// UpdateProfileScreen (The main implementation)
// --------------------------------------------------------------------------

/// A screen for updating the user's profile information.
class MyProfileScreenLight extends StatefulWidget {
  final UserProfile? userProfile;
  final VoidCallback onProfileUpdated;

  const MyProfileScreenLight({
    super.key,
    required this.userProfile,
    required this.onProfileUpdated,
  });

  @override
  State<MyProfileScreenLight> createState() => _MyProfileScreenLightState();
}

class _MyProfileScreenLightState extends State<MyProfileScreenLight> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  File? _newProfileImage;
  bool _isLoading = false;
  String? _message;

  @override
  void initState() {
    super.initState();
    // Prefill text fields with existing data
    if (widget.userProfile != null) {
      _fullNameController.text = widget.userProfile!.fullName ?? '';
      _bioController.text = widget.userProfile!.bio ?? '';
    }
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  /// Handles picking a new image from the gallery.
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _newProfileImage = File(pickedFile.path);
      });
    }
  }

  /// Sends the PUT request to update the profile.
  Future<void> _updateProfile() async {
    setState(() {
      _isLoading = true;
      _message = null;
    });

    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String? token = prefs.getString('token');

      if (token == null) {
        throw Exception('Authentication token not found. Please log in.');
      }

      final uri = Uri.parse("https://backend-vindie-stream.onrender.com/api/v1/users/profile");
      final request = http.MultipartRequest('PUT', uri);

      // Set the authorization header
      request.headers['Authorization'] = 'Bearer $token';

      // Add the text fields
      request.fields['fullName'] = _fullNameController.text;
      request.fields['bio'] = _bioController.text;

      // Add the new profile image file if selected
      if (_newProfileImage != null) {
        request.files.add(
          await http.MultipartFile.fromPath('profileImg', _newProfileImage!.path),
        );
      }

      // Send the request
      final response = await request.send();
      final responseBody = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        setState(() {
          _message = 'Profile updated successfully!';
        });
        widget.onProfileUpdated();
        Navigator.pop(context); // Navigate back to the profile screen
      } else {
        setState(() {
          _message = 'Failed to update profile. Status code: ${response.statusCode}. Error: $responseBody';
        });
        print('Update Failed: $responseBody');
      }
    } catch (e) {
      setState(() {
        _message = 'An error occurred during update: $e';
      });
      print('Update Error: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Update Profile'),
        backgroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                GestureDetector(
                  onTap: _pickImage,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.grey.shade200,
                    backgroundImage: _newProfileImage != null
                        ? FileImage(_newProfileImage!)
                        : (widget.userProfile?.profileImg != null
                        ? NetworkImage(widget.userProfile!.profileImg!)
                        : null) as ImageProvider?,
                    child: _newProfileImage == null && widget.userProfile?.profileImg == null
                        ? Icon(Icons.camera_alt, size: 40, color: Colors.grey.shade600)
                        : null,
                  ),
                ),
                const SizedBox(height: 24),
                TextField(
                  controller: _fullNameController,
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _bioController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Bio',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _isLoading ? null : _updateProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff7379BA),
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  child: const Text(
                    'Update Profile',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                if (_message != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Text(
                      _message!,
                      style: TextStyle(
                        color: _message!.contains('success') ? Colors.green : Colors.red,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            ),
          ),
          if (_isLoading)
            Container(
              color: Colors.black54,
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
        ],
      ),
    );
  }
}
