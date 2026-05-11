import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../model/movies_model_class.dart';
//
// class SpecificChannelPage extends StatefulWidget {
//   final String channelName;
//   final String channelImg;
//
//   const SpecificChannelPage(
//       {super.key, required this.channelName, required this.channelImg});
//
//
//   @override
//   State<SpecificChannelPage> createState() => _SpecificChannelPageState();
// }
//
// class _SpecificChannelPageState extends State<SpecificChannelPage> {
//   bool isSubscribed = false;
//   int selectedIndex = 0;
//   List<Movie> educationMovies = [];
//   final List<String> tabs = ["Movies", "Shorts", "Series", "Books"];
//
//
//   @override
//   void initState() {
//     super.initState();
//     educationMovies = [
//
//       Movie(
//           title: 'Angelina Jolie - Scarlett Johansson : THE SPY | NEW Action Movie 2025 | 4K Ultra',
//           youtubeVideoId: extractVideoId('https://youtu.be/-wnAtX1a9dE?si=1c-jnHexJfJ0DbND'),
//           introduction: 'When the menace known as the Joker emerges...',
//           cast: ['Christian Bale', 'Heath Ledger'],
//           director: 'Christopher Nolan',
//           writer: 'Jonathan Nolan',
//           imdbRating: '9.0',
//           duration: '2h 32m',
//           releaseDate: '2008-07-18',
//           genres: ['Action', 'Crime', 'Drama'],
//           languages: ['English', 'Mandarin'],
//           subtitles: ['English', 'Spanish'],
//           tags: ['IMAX', '4K', 'Dolby'],
//           trailers: [
//             'https://www.youtube.com/watch?v=LIF5BnugxYM',
//             'https://www.youtube.com/watch?v=dX8cybX7dSs'
//           ],
//           seasons: [
//             'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//             'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//           ],
//           episodes: [
//             'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//             'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//           ]),
//       Movie(
//           title: 'Hera Pheri 3 Full Comedy Movie | Akshay Kumar Best Comedy',
//           youtubeVideoId: extractVideoId('https://youtu.be/taVWqbckO8k?si=xGelNPF024Nx-xb6'),
//           introduction:
//           "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//           cast: ['Christian Bale', 'Heath Ledger'],
//           director: 'Mehmat Bozdagh',
//           writer: 'Mehmat Bozdagh',
//           imdbRating: '9.0',
//           duration: '1h 34m',
//           releaseDate: '2008-07-2021',
//           genres: ['Action', 'Crime', 'Drama'],
//           languages: ['English', 'Urdu'],
//           subtitles: ['English', 'Urdu', 'Turkey'],
//           tags: ['IMAX', '4K', 'Dolby'],
//           trailers: [
//             'https://www.youtube.com/watch?v=LIF5BnugxYM',
//             'https://www.youtube.com/watch?v=dX8cybX7dSs'
//           ],
//           seasons: [
//             'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//             'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//           ],
//           episodes: [
//             'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//             'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//           ]),
//       Movie(
//           title: 'Lost In Love',
//           youtubeVideoId: extractVideoId('https://www.youtube.com/watch?v=PMeHdc25BGE'),
//           introduction:
//           "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//           cast: ['Christian Bale', 'Heath Ledger'],
//           director: 'Mehmat Bozdagh',
//           writer: 'Mehmat Bozdagh',
//           imdbRating: '9.0',
//           duration: '1h 34m',
//           releaseDate: '2008-07-2021',
//           genres: ['Action', 'Crime', 'Drama'],
//           languages: ['English', 'Urdu'],
//           subtitles: ['English', 'Urdu', 'Turkey'],
//           tags: ['IMAX', '4K', 'Dolby'],
//           trailers: [
//             'https://www.youtube.com/watch?v=LIF5BnugxYM',
//             'https://www.youtube.com/watch?v=dX8cybX7dSs'
//           ],
//           seasons: [
//             'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//             'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//           ],
//           episodes: [
//             'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//             'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//           ]),
//       Movie(
//           title: 'WAR 2 | Official Trailer | Hrithik Roshan | NTR | Kiara Advani ',
//           youtubeVideoId: extractVideoId('https://youtu.be/mjBym9uKth4?si=b4XatQaWOfvmC21i'),
//           introduction:
//           "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//           cast: ['Christian Bale', 'Heath Ledger'],
//           director: 'Mehmat Bozdagh',
//           writer: 'Mehmat Bozdagh',
//           imdbRating: '9.0',
//           duration: '1h 34m',
//           releaseDate: '2008-07-2021',
//           genres: ['Action', 'Crime', 'Drama'],
//           languages: ['English', 'Urdu'],
//           subtitles: ['English', 'Urdu', 'Turkey'],
//           tags: ['IMAX', '4K', 'Dolby'],
//           trailers: [
//             'https://www.youtube.com/watch?v=LIF5BnugxYM',
//             'https://www.youtube.com/watch?v=dX8cybX7dSs'
//           ],
//           seasons: [
//             'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//             'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//           ],
//           episodes: [
//             'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//             'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//           ]),
//       Movie(
//           title: 'Always A Winner | Full Movie | A Dave Christiano Film | Do unto others...',
//           youtubeVideoId: extractVideoId('https://youtu.be/gUOIa70i6XU?si=CAQdAgJkjGbJ8o7m'),
//           introduction:
//           "The people of Anatolia were forced to live under the circumstances of the danger caused by the presence of Byzantine empire while suffering from Mongolian invasion. Kayı tribe is a frontiersman that remains its' presence at Söğüt. Because of where the tribe is located to face the Byzantine danger, they are in a continuous state of red alert. Giving the conditions and the sickness of Ertuğrul Ghazi, there occured a power vacuum. The power struggle caused by this war of principality is between Osman who is heroic and brave is the youngest child of Ertuğrul Ghazi and the uncle of Osman; Dündar and Gündüz who is good at statesmanship. Dündar, is the most succesfull man in the field of politics after his elder brother Ertuğrul Ghazi. After his brother's sickness emerged, his hunger towards power has increased. Dündar is born ready to defeat whomever is against him on this path to power. Aygül, on the other hand, is responsible for the women administration that lives in the Kayi tribe, and ever since they were a child she is in love with Osman and wishes to marry him. The brave and beautiful Bala Hanım who is the daughter of Şeyh Edebali, is after some truths to protect her people. For they both prioritize their people's future, Bala Hanım's and Osman's path has crossed. They fall in love at first sight. Although, betrayals and plots causes major obstacles for their love. Osman will fight internally and externally, both for the sake of Kayı tribe's future and for to rejoin with Bala Hanım by overcoming the obstacles they faced.",
//           cast: ['Christian Bale', 'Heath Ledger'],
//           director: 'Mehmat Bozdagh',
//           writer: 'Mehmat Bozdagh',
//           imdbRating: '9.0',
//           duration: '1h 34m',
//           releaseDate: '2008-07-2021',
//           genres: ['Action', 'Crime', 'Drama'],
//           languages: ['English', 'Urdu'],
//           subtitles: ['English', 'Urdu', 'Turkey'],
//           tags: ['IMAX', '4K', 'Dolby'],
//           trailers: [
//             'https://www.youtube.com/watch?v=LIF5BnugxYM',
//             'https://www.youtube.com/watch?v=dX8cybX7dSs'
//           ],
//           seasons: [
//             'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//             'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//           ],
//           episodes: [
//             'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//             'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//           ]),
//       Movie(
//           title: 'SOS',
//           youtubeVideoId: extractVideoId('https://youtu.be/jwErAY9QjMA?si=2j8lXPb62TBnsu0s'),
//           introduction: 'When the menace known as the Joker emerges...',
//           cast: ['Christian Bale', 'Heath Ledger'],
//           director: 'Christopher Nolan',
//           writer: 'Jonathan Nolan',
//           imdbRating: '9.0',
//           duration: '2h 32m',
//           releaseDate: '2008-07-18',
//           genres: ['Action', 'Crime', 'Drama'],
//           languages: ['English', 'Mandarin'],
//           subtitles: ['English', 'Spanish'],
//           tags: ['IMAX', '4K', 'Dolby'],
//           trailers: [
//             'https://www.youtube.com/watch?v=LIF5BnugxYM',
//             'https://www.youtube.com/watch?v=dX8cybX7dSs'
//           ],
//           seasons: [
//             'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//             'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//           ],
//           episodes: [
//             'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//             'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//           ]),
//       Movie(
//           title: 'Rich Man Mocks Mom & Son | @DramatizeMe',
//           youtubeVideoId: extractVideoId('https://youtu.be/Lx6gv0zBN8M?si=xb7pL4TrTNa53AF9'),
//           introduction: 'When the menace known as the Joker emerges...',
//           cast: ['Christian Bale', 'Heath Ledger'],
//           director: 'Christopher Nolan',
//           writer: 'Jonathan Nolan',
//           imdbRating: '9.0',
//           duration: '2h 32m',
//           releaseDate: '2008-07-18',
//           genres: ['Action', 'Crime', 'Drama'],
//           languages: ['English', 'Mandarin'],
//           subtitles: ['English', 'Spanish'],
//           tags: ['IMAX', '4K', 'Dolby'],
//           trailers: [
//             'https://www.youtube.com/watch?v=LIF5BnugxYM',
//             'https://www.youtube.com/watch?v=dX8cybX7dSs'
//           ],
//           seasons: [
//             'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//             'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//           ],
//           episodes: [
//             'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//             'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//           ]),
//       Movie(
//           title: 'SENSITIVE MATTER (Episode 1) ♥ TOP ROMANTIC MOVIES',
//           youtubeVideoId: extractVideoId('https://youtu.be/ljx7ETuOJmM?si=tAtg6zNKJI4YFux9'),
//           introduction: 'When the menace known as the Joker emerges...',
//           cast: ['Christian Bale', 'Heath Ledger'],
//           director: 'Christopher Nolan',
//           writer: 'Jonathan Nolan',
//           imdbRating: '9.0',
//           duration: '2h 32m',
//           releaseDate: '2008-07-18',
//           genres: ['Action', 'Crime', 'Drama'],
//           languages: ['English', 'Mandarin'],
//           subtitles: ['English', 'Spanish'],
//           tags: ['IMAX', '4K', 'Dolby'],
//           trailers: [
//             'https://www.youtube.com/watch?v=LIF5BnugxYM',
//             'https://www.youtube.com/watch?v=dX8cybX7dSs'
//           ],
//           seasons: [
//             'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//             'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//           ],
//           episodes: [
//             'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//             'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//           ]),
//       Movie(
//           title: 'The Lady of Heaven | Best Action Drama Movie In English | Full HD',
//           youtubeVideoId: extractVideoId('https://youtu.be/bc9q__VbYL4?si=77-JfN9gD50dNDXW'),
//           introduction: 'When the menace known as the Joker emerges...',
//           cast: ['Christian Bale', 'Heath Ledger'],
//           director: 'Christopher Nolan',
//           writer: 'Jonathan Nolan',
//           imdbRating: '9.0',
//           duration: '2h 32m',
//           releaseDate: '2008-07-18',
//           genres: ['Action', 'Crime', 'Drama'],
//           languages: ['English', 'Mandarin'],
//           subtitles: ['English', 'Spanish'],
//           tags: ['IMAX', '4K', 'Dolby'],
//           trailers: [
//             'https://www.youtube.com/watch?v=LIF5BnugxYM',
//             'https://www.youtube.com/watch?v=dX8cybX7dSs'
//           ],
//           seasons: [
//             'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//             'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//           ],
//           episodes: [
//             'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//             'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//           ]),
//       Movie(
//           title: 'SEASON 1 EPISODE 1 - Ren: The Girl with the Mark',
//           youtubeVideoId: extractVideoId('https://youtu.be/DwXrfN_-GuE?si=511zVzNZwTvomIJ4'),
//           introduction: 'When the menace known as the Joker emerges...',
//           cast: ['Christian Bale', 'Heath Ledger'],
//           director: 'Christopher Nolan',
//           writer: 'Jonathan Nolan',
//           imdbRating: '9.0',
//           duration: '2h 32m',
//           releaseDate: '2008-07-18',
//           genres: ['Action', 'Crime', 'Drama'],
//           languages: ['English', 'Mandarin'],
//           subtitles: ['English', 'Spanish'],
//           tags: ['IMAX', '4K', 'Dolby'],
//           trailers: [
//             'https://www.youtube.com/watch?v=LIF5BnugxYM',
//             'https://www.youtube.com/watch?v=dX8cybX7dSs'
//           ],
//           seasons: [
//             'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//             'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//           ],
//           episodes: [
//             'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//             'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//           ]),
//       Movie(
//           title: 'Since I Met U EP01 | She mistook him for her crush and kissed him | Fresh Drama Pro',
//           youtubeVideoId: extractVideoId('https://youtu.be/4J3UrDSNAQk?si=wu55q4Jf0zIiAYC7'),
//           introduction: 'When the menace known as the Joker emerges...',
//           cast: ['Christian Bale', 'Heath Ledger'],
//           director: 'Christopher Nolan',
//           writer: 'Jonathan Nolan',
//           imdbRating: '9.0',
//           duration: '2h 32m',
//           releaseDate: '2008-07-18',
//           genres: ['Action', 'Crime', 'Drama'],
//           languages: ['English', 'Mandarin'],
//           subtitles: ['English', 'Spanish'],
//           tags: ['IMAX', '4K', 'Dolby'],
//           trailers: [
//             'https://www.youtube.com/watch?v=LIF5BnugxYM',
//             'https://www.youtube.com/watch?v=dX8cybX7dSs'
//           ],
//           seasons: [
//             'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//             'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//           ],
//           episodes: [
//             'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//             'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//           ]),
//       Movie(
//           title: '[English Dubbed] Top 9 Most Loved And Romantic Turkish Drama Series 2025',
//           youtubeVideoId: extractVideoId('https://youtu.be/TnRBEspHvCw?si=1dkke7LtEP_5uaWt'),
//           introduction: 'When the menace known as the Joker emerges...',
//           cast: ['Christian Bale', 'Heath Ledger'],
//           director: 'Christopher Nolan',
//           writer: 'Jonathan Nolan',
//           imdbRating: '9.0',
//           duration: '2h 32m',
//           releaseDate: '2008-07-18',
//           genres: ['Action', 'Crime', 'Drama'],
//           languages: ['English', 'Mandarin'],
//           subtitles: ['English', 'Spanish'],
//           tags: ['IMAX', '4K', 'Dolby'],
//           trailers: [
//             'https://www.youtube.com/watch?v=LIF5BnugxYM',
//             'https://www.youtube.com/watch?v=dX8cybX7dSs'
//           ],
//           seasons: [
//             'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//             'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//           ],
//           episodes: [
//             'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//             'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//           ]),
//       Movie(
//           title: 'The Owl Woman : New Action Movie 2025 | Angelina Jolie | Full Movie | 4K Ultra',
//           youtubeVideoId: extractVideoId('https://youtu.be/dGiaysu3fzY?si=L2wCL-Y_eoa4LKE_'),
//           introduction:
//           'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
//           cast: ['Christian Bale', 'Heath Ledger'],
//           director: 'Christopher Nolan',
//           writer: 'Mehmat Bozdagh',
//           imdbRating: '9.0',
//           duration: '2h 32m',
//           releaseDate: '2008-07-18',
//           genres: ['Action', 'Crime', 'Drama'],
//           languages: ['English', 'Mandarin'],
//           subtitles: ['English', 'Spanish'],
//           tags: ['IMAX', '4K', 'Dolby'],
//           trailers: [
//             'https://www.youtube.com/watch?v=LIF5BnugxYM',
//             'https://www.youtube.com/watch?v=dX8cybX7dSs'
//           ],
//           seasons: [
//             'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//             'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//           ],
//           episodes: [
//             'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//             'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//           ]),
//       Movie(
//           title: 'The Game Changer',
//           youtubeVideoId:
//           extractVideoId('https://youtu.be/JKe3BRyWU4U?si=d-T9P3Zqzf3QkQ36'),
//           introduction:
//           'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
//           cast: ['Christian Bale', 'Heath Ledger'],
//           director: 'Mehmat Bozdagh',
//           writer: 'Mehmat Bozdagh',
//           imdbRating: '9.0',
//           duration: '2h 32m',
//           releaseDate: '2008-07-18',
//           genres: ['Action', 'Crime', 'Drama'],
//           languages: ['English', 'Mandarin'],
//           subtitles: ['English', 'Spanish'],
//           tags: ['IMAX', '4K', 'Dolby'],
//           trailers: [
//             'https://www.youtube.com/watch?v=LIF5BnugxYM',
//             'https://www.youtube.com/watch?v=dX8cybX7dSs'
//           ],
//           seasons: [
//             'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//             'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//           ],
//           episodes: [
//             'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//             'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//           ]),
//       Movie(
//           title: 'Mera Intkam Dekhegi - Shaadi Mein Zaroor Aana Full Movie With English Subtitle - Rajkumar Rao, Kriti',
//           youtubeVideoId:
//           extractVideoId('https://youtu.be/ow0u5RTaIwQ?si=yyjJcYrgFisvSChb'),
//           introduction:
//           'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
//           cast: ['Christian Bale', 'Heath Ledger'],
//           director: 'Mehmat Bozdagh',
//           writer: 'Mehmat Bozdagh',
//           imdbRating: '9.0',
//           duration: '2h 32m',
//           releaseDate: '2008-07-18',
//           genres: ['Action', 'Crime', 'Drama'],
//           languages: ['English', 'Mandarin'],
//           subtitles: ['English', 'Spanish'],
//           tags: ['IMAX', '4K', 'Dolby'],
//           trailers: [
//             'https://www.youtube.com/watch?v=LIF5BnugxYM',
//             'https://www.youtube.com/watch?v=dX8cybX7dSs'
//           ],
//           seasons: [
//             'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//             'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//           ],
//           episodes: [
//             'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//             'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//           ]),
//       Movie(
//           title: 'Mary 2025',
//           youtubeVideoId: extractVideoId('https://youtu.be/bQAABhezG6I?si=BSEz0WqOmJ5YkDSl'),
//           introduction:
//           'The hit Turkish drama show from TRT, Ertugrul Ghazi, is now available in Urdu, dubbed by PTV | Pakistan Television Corporation Limited.',
//           cast: ['Christian Bale', 'Heath Ledger'],
//           director: 'Christopher Nolan',
//           writer: 'Mehmat Bozdagh',
//           imdbRating: '9.0',
//           duration: '2h 32m',
//           releaseDate: '2008-07-18',
//           genres: ['Action', 'Crime', 'Drama'],
//           languages: ['English', 'Mandarin'],
//           subtitles: ['English', 'Spanish'],
//           tags: ['IMAX', '4K', 'Dolby'],
//           trailers: [
//             'https://www.youtube.com/watch?v=LIF5BnugxYM',
//             'https://www.youtube.com/watch?v=dX8cybX7dSs'
//           ],
//           seasons: [
//             'https://www.youtube.com/watch?v=7x5jfsZLDVo',
//             'https://www.youtube.com/watch?v=2gI7M8YWBfM',
//           ],
//           episodes: [
//             'https://www.youtube.com/watch?v=moHa5xIOZ18&t=34s',
//             'https://www.youtube.com/watch?v=1USWVZjTRw8&t=36s',
//           ]),
//     ];
//   }
//   String extractVideoId(String url) {
//     final uri = Uri.tryParse(url);
//     if (uri == null) return url;
//
//     if (uri.queryParameters.containsKey('v')) {
//       return uri.queryParameters['v']!;
//     } else if (uri.pathSegments.isNotEmpty) {
//       return uri.pathSegments.last;
//     }
//     return url;
//   }
//
//
//
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     final List<Widget> tabContents = [
//       VideoSection(), // Home Tab Content
//
//       _educationMoviesList(),
//       VideoSection(), // Home Tab Content
//
//       _educationMoviesList(),
//       VideoSection(),
//
//     ];
//     return Scaffold(
//       backgroundColor: Color(0xff7379BA),
//       appBar: AppBar(
//         leading: IconButton(onPressed: () {
//           Navigator.pop(context);
//         }
//             , icon: Icon(Icons.arrow_back, color: Colors.white,)),
//         backgroundColor: Color(0xff7379BA),
//         title: Text(widget.channelName, style: TextStyle(color: Colors.white)),
//         centerTitle: true,
//
//         elevation: 0,
//         iconTheme: const IconThemeData(color: Colors.black),
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   Image.asset(
//                     "assets/images/ban.jpg",
//                     fit: BoxFit.fill,
//                     width: double.infinity,
//                     height: 140,
//                   ),
//                   const SizedBox(height: 10),
//
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 10),
//                     child: Container(
//                       padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
//                       decoration: BoxDecoration(
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.1),
//                             blurRadius: 10,
//                             spreadRadius: 5,
//                             offset: const Offset(0, 5),
//                           ),
//                         ],
//                         color: Color(0xff7379BA),
//                         borderRadius: BorderRadius.circular(7),
//                       ),
//                       child: Row(
//                         children: [
//                           Container(
//
//                             child: CircleAvatar(
//                               backgroundImage: AssetImage(widget.channelImg),
//                               radius: 28,
//                             ),
//                           ),
//                           const SizedBox(width: 10),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(widget.channelName, style: TextStyle(
//                                     fontSize: 18, fontWeight: FontWeight.bold,
//                                     color: Colors.white)),
//                                 Text("@" + "${widget.channelName}" + "Official",
//                                     style: TextStyle(color: Colors.white)),
//                                 Text("4.05M subscribers • 967 videos",
//                                     style: TextStyle(color: Colors.white)),
//                               ],
//                             ),
//                           ),
//
//                         ],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 10.0),
//                     child: Container(
//                       width: double.infinity,
//                       height: 40,
//
//                       child: ElevatedButton(
//                         onPressed: () {
//                           setState(() {
//                             isSubscribed = !isSubscribed;
//                           });
//                         },
//                         style: ElevatedButton.styleFrom(
//                           elevation: 0,
//                           backgroundColor: isSubscribed ? Colors.white : Colors
//                               .red,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(20)),
//                         ),
//                         child: Text(
//                           isSubscribed ? "Subscribed" : "Subscribe",
//                           style: TextStyle(color: isSubscribed
//                               ? Colors.black
//                               : Colors.white),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//
//                   // Tabs Section
//                   Container(
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//
//                     ),
//                     height: 51,
//
//                     child: ListView.builder(
//                       scrollDirection: Axis.horizontal,
//                       itemCount: tabs.length,
//                       itemBuilder: (context, index) {
//                         return GestureDetector(
//                           onTap: () {
//                             setState(() {
//                               selectedIndex = index;
//                             });
//                           },
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 15, vertical: 10),
//                             child: Column(
//                               children: [
//                                 Text(
//                                   tabs[index],
//                                   style: TextStyle(
//                                     fontSize: 16,
//                                     fontWeight: selectedIndex == index
//                                         ? FontWeight.bold
//                                         : FontWeight.normal,
//                                     color: selectedIndex == index
//                                         ? Colors.black
//                                         : Colors.grey,
//                                   ),
//                                 ),
//                                 if (selectedIndex == index)
//                                   Container(
//                                     margin: const EdgeInsets.only(top: 5),
//                                     height: 3,
//                                     width: 30,
//                                     color: Colors.black,
//                                   ),
//                               ],
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//
//                   tabContents[selectedIndex], // ✅ Allow scrolling content
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//
//     );
//   }
//
//   Widget _educationMoviesList() {
//     return GridView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       padding: const EdgeInsets.symmetric(horizontal: 8),
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         crossAxisSpacing: 12,
//         mainAxisSpacing: 12,
//         childAspectRatio: 1.1,
//
//       ),
//       itemCount: educationMovies.length,
//       itemBuilder: (context, index) {
//         return VideoCardWidget(movie: educationMovies[index]);
//       },
//     );
//   }
//
//
// }
//
// class VideoSection extends StatelessWidget {
//   const VideoSection({super.key});
//
//   final List<Map<String, String>> videos = const [
//     {
//       "thumbnail": "assets/images/b1.jpeg",
//       "title": "Donkey Meat Prank | Gadha Ka Goosht Bechna | By Nadir Ali In P4PAKAO",
//       "channel": "P 4 Pakao",
//       "views": "19M views",
//       "timeAgo": "8 years ago",
//       "duration": "6:32",
//       "profileImage": "assets/images/roma1.jpg"
//     },
//     {
//       "thumbnail": "assets/images/b2.jpeg",
//       "title": "Funny Public Reaction | Unexpected Prank | Must Watch!",
//       "channel": "P 4 Pakao",
//       "views": "10M views",
//       "timeAgo": "5 years ago",
//       "duration": "8:15",
//       "profileImage": "assets/images/roma1.jpg"
//     },
//     {
//       "thumbnail": "assets/images/b3.jpg",
//       "title": "Crazy Social Experiment | People's Reactions Are Priceless!",
//       "channel": "P 4 Pakao",
//       "views": "25M views",
//       "timeAgo": "3 years ago",
//       "duration": "12:05",
//       "profileImage": "assets/images/roma1.jpg"
//     },
//     {
//       "thumbnail": "assets/images/b4.jpg",
//       "title": "Crazy Social Experiment | People's Reactions Are Priceless!",
//       "channel": "P 4 Pakao",
//       "views": "25M views",
//       "timeAgo": "3 years ago",
//       "duration": "12:05",
//       "profileImage": "assets/images/roma1.jpg"
//     },
//     {
//       "thumbnail": "assets/images/b1.jpeg",
//       "title": "Crazy Social Experiment | People's Reactions Are Priceless!",
//       "channel": "P 4 Pakao",
//       "views": "25M views",
//       "timeAgo": "3 years ago",
//       "duration": "12:05",
//       "profileImage": "assets/images/roma1.jpg"
//     },
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       shrinkWrap: true,
//       physics: NeverScrollableScrollPhysics(),
//       itemCount: videos.length,
//       itemBuilder: (context, index) {
//         final video = videos[index];
//
//         return Column(
//           children: [
//             Stack(
//               children: [
//                 Image.asset(
//                   video["thumbnail"]!,
//                   width: double.infinity,
//                   height: 200,
//                   fit: BoxFit.fill,
//                 ),
//                 Positioned(
//                   bottom: 10,
//                   right: 10,
//                   child: Container(
//                     padding: const EdgeInsets.all(5),
//                     color: Colors.black,
//                     child: Text(
//                       video["duration"]!,
//                       style: const TextStyle(color: Colors.white, fontSize: 14),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 10),
//
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 10),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   CircleAvatar(
//                     backgroundImage: AssetImage(video["profileImage"]!),
//                     radius: 25,
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           video["title"]!,
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                           style: const TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white),
//                         ),
//                         const SizedBox(height: 5),
//                         Text(
//                           "${video["channel"]} • ${video["views"]} • ${video["timeAgo"]}",
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                           style: const TextStyle(color: Colors.grey),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const Icon(Icons.more_vert, color: Colors.white),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 10),
//           ],
//         );
//       },
//     );
//   }
// }


class VideoPlayerScreen extends StatefulWidget {
  final String videoId;
  const VideoPlayerScreen({super.key, required this.videoId});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
        forceHD: true,
      ),
    );
  }


  @override
  void dispose() {
    _controller.pause();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return YoutubePlayerBuilder(
      player: YoutubePlayer(
        controller: _controller,
        showVideoProgressIndicator: true,
      ),
      builder: (context, player) {
        return Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            title: const Text("Now Playing"),
            backgroundColor: Colors.black,
          ),
          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(child: Center(child: player)),

            ],
          ),
        );
      },
    );
  }
}


// --- Placeholder Models for a complete example ---
// NOTE: These are for demonstration and may need to be adjusted
// to match your actual backend response for movies and books.

// A model for a book received from the backend.
class BookResponse {
  final String id;
  final String title;
  final String description;
  final String? posterUrl;
  final String? bookPath;

  BookResponse({
    required this.id,
    required this.title,
    required this.description,
    this.posterUrl,
    this.bookPath,
  });

  factory BookResponse.fromJson(Map<String, dynamic> json) {
    return BookResponse(
      id: json['_id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      posterUrl: json['posterUrl'] as String?,
      bookPath: json['bookPath'] as String?,
    );
  }
}

// A model for a movie received from the backend.
class MovieResponse {
  final String id;
  final String title;
  final String description;
  final String videoUrl;
  final String? posterUrl;

  MovieResponse({
    required this.id,
    required this.title,
    required this.description,
    required this.videoUrl,
    this.posterUrl,
  });

  factory MovieResponse.fromJson(Map<String, dynamic> json) {
    return MovieResponse(
      id: json['_id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      videoUrl: json['videoUrl'] as String,
      posterUrl: json['posterUrl'] as String?,
    );
  }
}

// A model for the episode data received from the backend.
class EpisodeResponse {
  final int episodeNumber;
  final String? episodePoster;
  final String? videoUrl;
  final String? trailerUrl;
  final List<dynamic> episodeDetails;
  final List<dynamic> views;
  final List<dynamic> likes;
  final List<dynamic> dislikes;
  final List<dynamic> shares;

  EpisodeResponse({
    required this.episodeNumber,
    this.episodePoster,
    this.videoUrl,
    this.trailerUrl,
    required this.episodeDetails,
    required this.views,
    required this.likes,
    required this.dislikes,
    required this.shares,
  });

  factory EpisodeResponse.fromJson(Map<String, dynamic> json) {
    return EpisodeResponse(
      episodeNumber: json['episodeNumber'] as int,
      episodePoster: json['episodePoster'] as String?,
      videoUrl: json['videoUrl'] as String?,
      trailerUrl: json['trailerUrl'] as String?,
      episodeDetails: json['episodeDetails'] as List<dynamic>,
      views: json['views'] as List<dynamic>,
      likes: json['likes'] as List<dynamic>,
      dislikes: json['dislikes'] as List<dynamic>,
      shares: json['shares'] as List<dynamic>,
    );
  }
}

// A model for the season data received from the backend.
class SeasonResponse {
  final int seasonNumber;
  final String? seasonPoster;
  final List<EpisodeResponse> episodes;

  SeasonResponse({
    required this.seasonNumber,
    this.seasonPoster,
    required this.episodes,
  });

  factory SeasonResponse.fromJson(Map<String, dynamic> json) {
    var episodeList = json['episodes'] as List;
    List<EpisodeResponse> episodeModels =
    episodeList.map((i) => EpisodeResponse.fromJson(i)).toList();

    return SeasonResponse(
      seasonNumber: json['seasonNumber'] as int,
      seasonPoster: json['seasonPoster'] as String?,
      episodes: episodeModels,
    );
  }
}

// The main model for the series data received from the backend.
class SeriesResponse {
  final String id;
  final String title;
  final String description;
  final String videoType;
  final String creator;
  final List<SeasonResponse> seasons;
  final String createdAt;
  final String updatedAt;
  final int v;

  SeriesResponse({
    required this.id,
    required this.title,
    required this.description,
    required this.videoType,
    required this.creator,
    required this.seasons,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory SeriesResponse.fromJson(Map<String, dynamic> json) {
    var seasonList = json['seasons'] as List;
    List<SeasonResponse> seasonModels =
    seasonList.map((i) => SeasonResponse.fromJson(i)).toList();

    return SeriesResponse(
      id: json['_id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      videoType: json['videoType'] as String,
      creator: json['creator'] as String,
      seasons: seasonModels,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
      v: json['__v'] as int,
    );
  }
}

// Short video model
class ShortVideo {
  final String id;
  final String description;
  final String videoUrl;
  final String creatorId;
  final List<dynamic> likes;
  final List<dynamic> dislikes;
  final List<dynamic> shares;

  ShortVideo({
    required this.id,
    required this.description,
    required this.videoUrl,
    required this.creatorId,
    required this.likes,
    required this.dislikes,
    required this.shares,
  });

  factory ShortVideo.fromJson(Map<String, dynamic> json) {
    return ShortVideo(
      id: json['_id'],
      description: json['description'] ?? 'No description available',
      videoUrl: json['videoUrl'],
      creatorId: json['creator'],
      likes: json['likes'] ?? [],
      dislikes: json['dislikes'] ?? [],
      shares: json['shares'] ?? [],
    );
  }
}

//
// class SpecificChannelPage extends StatefulWidget {
//   // Now takes a creatorId instead of a channelId.
//   final String creatorId;
//   const SpecificChannelPage({Key? key, required this.creatorId}) : super(key: key);
//
//   @override
//   _SpecificChannelPageState createState() => _SpecificChannelPageState();
// }
//
// class _SpecificChannelPageState extends State<SpecificChannelPage> {
//   late Future<Map<String, dynamic>> _channelDataFuture;
//   // Updated API URL to the creator profile endpoint.
//   final String _apiUrl = 'https://backend-vindie-stream.onrender.com/api/v1/users/creator-profile';
//
//   @override
//   void initState() {
//     super.initState();
//     // Pass the creatorId to the fetch function.
//     _channelDataFuture = _fetchChannelData(widget.creatorId);
//   }
//
//   // Fetches creator-specific data from the backend API.
//   Future<Map<String, dynamic>> _fetchChannelData(String creatorId) async {
//     try {
//       // The API call now targets a specific creator profile using the ID.
//       final response = await http.get(Uri.parse('$_apiUrl/$creatorId'));
//
//       if (response.statusCode == 200) {
//         final Map<String, dynamic> responseData = jsonDecode(response.body);
//
//         // Assuming the response structure contains a 'creator' object with content lists.
//         final creatorData = responseData['creator'];
//
//         // Parse and return the content lists from the creator object.
//         return {
//           'shorts': (creatorData['shorts'] as List).map((json) => ShortVideo.fromJson(json)).toList(),
//           'movies': (creatorData['movies'] as List).map((json) => MovieResponse.fromJson(json)).toList(),
//           'series': (creatorData['series'] as List).map((json) => SeriesResponse.fromJson(json)).toList(),
//           'books': (creatorData['books'] as List).map((json) => BookResponse.fromJson(json)).toList(),
//         };
//       } else {
//         throw Exception('Failed to load creator profile. Status code: ${response.statusCode}');
//       }
//     } catch (e) {
//       print('Error fetching creator data: $e');
//       throw Exception('An error occurred: $e');
//     }
//   }
//
//   // A helper widget to build a section for a specific content type.
//   Widget _buildContentSection({
//     required String title,
//     required List<dynamic> items,
//   }) {
//     if (items.isEmpty) {
//       return const SizedBox.shrink(); // Don't show the section if there's no data.
//     }
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Text(
//             title,
//             style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//           ),
//         ),
//         SizedBox(
//           height: 200, // Adjust height as needed
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: items.length,
//             itemBuilder: (context, index) {
//               // Get the item from the list.
//               final item = items[index];
//               String posterUrl = '';
//
//               // Determine the poster URL based on the item type.
//               if (item is ShortVideo) {
//                 // Shorts often use a video frame as a poster,
//                 // for this example we'll use a placeholder.
//                 posterUrl = 'https://placehold.co/120x200/png?text=Short';
//               } else if (item is SeriesResponse) {
//                 // Use the first season's poster for the series tile.
//                 posterUrl = item.seasons.isNotEmpty ? item.seasons[0].seasonPoster ?? '' : '';
//               } else if (item is MovieResponse) {
//                 posterUrl = item.posterUrl ?? '';
//               } else if (item is BookResponse) {
//                 posterUrl = item.posterUrl ?? '';
//               }
//
//               return Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Column(
//                   children: [
//                     Container(
//                       width: 120,
//                       height: 150,
//                       decoration: BoxDecoration(
//                         color: Colors.grey[300],
//                         borderRadius: BorderRadius.circular(8),
//                         image: posterUrl.isNotEmpty
//                             ? DecorationImage(
//                           image: NetworkImage(posterUrl),
//                           fit: BoxFit.cover,
//                           onError: (exception, stackTrace) {
//                             // Handle image loading errors.
//                             print('Error loading image: $exception');
//                           },
//                         )
//                             : null,
//                       ),
//                       child: posterUrl.isEmpty
//                           ? const Center(child: Text('No Image'))
//                           : null,
//                     ),
//                     const SizedBox(height: 8),
//                     SizedBox(
//                       width: 120,
//                       child: Text(
//                         item is SeriesResponse ? item.title :
//                         item is MovieResponse ? item.title :
//                         item is BookResponse ? item.title :
//                         item is ShortVideo ? item.description : '',
//                         textAlign: TextAlign.center,
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                         style: const TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Channel Details'),
//       ),
//       body: FutureBuilder<Map<String, dynamic>>(
//         future: _channelDataFuture,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (snapshot.hasError) {
//             return Center(child: Text('Error: ${snapshot.error}'));
//           } else if (snapshot.hasData) {
//             final data = snapshot.data!;
//             final List<ShortVideo> shorts = data['shorts'];
//             final List<MovieResponse> movies = data['movies'];
//             final List<SeriesResponse> series = data['series'];
//             final List<BookResponse> books = data['books'];
//
//             return SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Build a UI section for each content type.
//                   _buildContentSection(title: 'Shorts', items: shorts),
//                   _buildContentSection(title: 'Movies', items: movies),
//                   _buildContentSection(title: 'Series', items: series),
//                   _buildContentSection(title: 'Books', items: books),
//                 ],
//               ),
//             );
//           } else {
//             return const Center(child: Text('No content found for this channel.'));
//           }
//         },
//       ),
//     );
//   }
// }



class CreatorProfile {
  final String id;
  final String fullName;
  final int subscribersCount;
  final String profileImg;

  CreatorProfile({
    required this.id,
    required this.fullName,
    required this.subscribersCount,
    required this.profileImg,
  });

  factory CreatorProfile.fromJson(Map<String, dynamic> json) {
    // We now have to navigate through the 'user' key to get the data
    final userJson = json['user'];
    return CreatorProfile(
      id: userJson['_id'],
      fullName: userJson['fullName'] ?? 'Unknown Creator',
      subscribersCount: userJson['subscribers'] ?? 0, // Note the key is 'subscribers', not 'subscribersCount'
      profileImg: userJson['profileImg'] ?? 'https://via.placeholder.com/150',
    );
  }
}

class MovieCreator {
  final String id;
  final String title;
  final String moviePoster;
  final String description;

  MovieCreator({required this.id, required this.title, required this.moviePoster, required this.description});

  factory MovieCreator.fromJson(Map<String, dynamic> json) {
    return MovieCreator(
      id: json['_id'],
      title: json['title'] ?? 'No Title',
      moviePoster: json['moviePoster'],
      description: json['description'] ?? 'No Description',
    );
  }
}

class Short {
  final String id;
  final String description;
  final String videoUrl;
  final String creatorId;

  Short({
    required this.id,
    required this.description,
    required this.videoUrl,
    required this.creatorId,
  });

  factory Short.fromJson(Map<String, dynamic> json) {
    return Short(
      id: json['_id'],
      description: json['description'] ?? 'No description',
      videoUrl: json['videoUrl'] ?? '',
      creatorId: json['creator'] ?? '',
    );
  }
}
class SpecificChannelPage extends StatefulWidget {
  final String creatorId;

  const SpecificChannelPage({Key? key, required this.creatorId}) : super(key: key);

  @override
  State<SpecificChannelPage> createState() => _SpecificChannelPageState();
}

class _SpecificChannelPageState extends State<SpecificChannelPage> {
  CreatorProfile? _creatorProfile;
  List<MovieCreator> _movies = [];
  List<Short> _shorts = [];
  bool _isLoading = true;
  String? _errorMessage;
  final String _apiUrl = "https://backend-vindie-stream.onrender.com/api/v1/users/creator-profile";

  @override
  void initState() {
    super.initState();
    // Start fetching the creator's profile and content
    _fetchCreatorData();
  }

  Future<void> _fetchCreatorData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');

    if (token == null) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Authentication token not found. Please log in.';
      });
      return;
    }

    try {
      final response = await http.get(
        // Use a GET request and pass the creatorId as a query parameter
        Uri.parse('$_apiUrl?creatorId=${widget.creatorId}'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      print('Creator Profile Response Status Code: ${response.statusCode}');
      print('Creator Profile Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);

        setState(() {
          _creatorProfile = CreatorProfile.fromJson(responseBody);

          // Parse movies and shorts from the 'content' key
          _movies = (responseBody['content']['movies'] as List)
              .map((json) => MovieCreator.fromJson(json))
              .toList();
          _shorts = (responseBody['content']['shorts'] as List)
              .map((json) => Short.fromJson(json))
              .toList();

          _isLoading = false;
        });
      } else {
        final responseBody = jsonDecode(response.body);
        setState(() {
          _isLoading = false;
          _errorMessage = 'Failed to load creator profile. Status code: ${response.statusCode}. Error: ${responseBody['message']}';
        });
      }
    } on FormatException catch (e) {
      // Handle the specific case where the response is not valid JSON
      setState(() {
        _isLoading = false;
        _errorMessage = 'An error occurred: Received an invalid response from the server. This may indicate a server-side issue or an incorrect API call. Details: $e';
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'An error occurred while fetching profile data: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Channel Profile'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _errorMessage != null
          ? Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            _errorMessage!,
            style: const TextStyle(color: Colors.red, fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ),
      )
          : SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Profile Header Section
            Container(
              color: Colors.grey[200],
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage(_creatorProfile!.profileImg),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _creatorProfile!.fullName,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${_creatorProfile!.subscribersCount} subscribers',
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            ),
            // Tabs for content
            DefaultTabController(
              length: 2, // Number of tabs for Movies and Shorts
              child: Column(
                children: [
                  const TabBar(
                    tabs: [
                      Tab(text: 'Movies'),
                      Tab(text: 'Shorts'),
                    ],
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.7, // Adjust height as needed
                    child: TabBarView(
                      children: [
                        // Movies Tab Content
                        _buildContentGrid(_movies.map((m) => m.moviePoster).toList()),
                        // Shorts Tab Content
                        _buildContentGrid(_shorts.map((s) => s.videoUrl).toList()),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContentGrid(List<String> urls) {
    if (urls.isEmpty) {
      return const Center(child: Text('No content available.'));
    }
    return GridView.builder(
      padding: const EdgeInsets.all(8.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8.0,
        mainAxisSpacing: 8.0,
        childAspectRatio: 0.7, // Adjust to fit your content's aspect ratio
      ),
      itemCount: urls.length,
      itemBuilder: (context, index) {
        // Use a placeholder image as we only have the URL for a video, not a thumbnail
        return Image.network(
          urls[index],
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            // Placeholder for videos that don't have a direct image URL
            return Container(
              color: Colors.black,
              child: const Icon(Icons.videocam, color: Colors.white),
            );
          },
        );
      },
    );
  }
}

