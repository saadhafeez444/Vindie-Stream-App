// To parse this JSON data, do
//
//     final responseModel = responseModelFromJson(jsonString);

import 'dart:convert';

ResponseModel responseModelFromJson(String str) => ResponseModel.fromJson(json.decode(str));

String responseModelToJson(ResponseModel data) => json.encode(data.toJson());

class ResponseModel {
  final List<Book> topFiftyBooks;
  final List<Book> topFiftyComicBooks;
  final List<Anime> topFiftyAnime;

  ResponseModel({
    required this.topFiftyBooks,
    required this.topFiftyComicBooks,
    required this.topFiftyAnime,
  });

  factory ResponseModel.fromJson(Map<String, dynamic> json) => ResponseModel(
    topFiftyBooks: List<Book>.from(json["topFiftyBooks"].map((x) => Book.fromJson(x))),
    topFiftyComicBooks: List<Book>.from(json["topFiftyComicBooks"].map((x) => Book.fromJson(x))),
    topFiftyAnime: List<Anime>.from(json["topFiftyAnime"].map((x) => Anime.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "topFiftyBooks": List<dynamic>.from(topFiftyBooks.map((x) => x.toJson())),
    "topFiftyComicBooks": List<dynamic>.from(topFiftyComicBooks.map((x) => x.toJson())),
    "topFiftyAnime": List<dynamic>.from(topFiftyAnime.map((x) => x.toJson())),
  };
}

class Anime {
  final String id;
  final String title;
  final String description;
  final String videoType;
  final String creator;
  final List<Season> seasons;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;

  Anime({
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

  factory Anime.fromJson(Map<String, dynamic> json) => Anime(
    id: json["_id"],
    title: json["title"],
    description: json["description"],
    videoType: json["videoType"],
    creator: json["creator"],
    seasons: List<Season>.from(json["seasons"].map((x) => Season.fromJson(x))),
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "description": description,
    "videoType": videoType,
    "creator": creator,
    "seasons": List<dynamic>.from(seasons.map((x) => x.toJson())),
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
    "__v": v,
  };
}

class Season {
  final int seasonNumber;
  final String seasonPoster;
  final List<Episode> episodes;

  Season({
    required this.seasonNumber,
    required this.seasonPoster,
    required this.episodes,
  });

  factory Season.fromJson(Map<String, dynamic> json) => Season(
    seasonNumber: json["seasonNumber"],
    seasonPoster: json["seasonPoster"],
    episodes: List<Episode>.from(json["episodes"].map((x) => Episode.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "seasonNumber": seasonNumber,
    "seasonPoster": seasonPoster,
    "episodes": List<dynamic>.from(episodes.map((x) => x.toJson())),
  };
}

class Episode {
  final int episodeNumber;
  final String episodePoster;
  final String videoUrl;
  final dynamic trailerUrl;
  final List<dynamic> episodeDetails;
  final List<dynamic> views;
  final List<dynamic> likes;
  final List<dynamic> dislikes;
  final List<dynamic> shares;

  Episode({
    required this.episodeNumber,
    required this.episodePoster,
    required this.videoUrl,
    required this.trailerUrl,
    required this.episodeDetails,
    required this.views,
    required this.likes,
    required this.dislikes,
    required this.shares,
  });

  factory Episode.fromJson(Map<String, dynamic> json) => Episode(
    episodeNumber: json["episodeNumber"],
    episodePoster: json["episodePoster"],
    videoUrl: json["videoUrl"],
    trailerUrl: json["trailerUrl"],
    episodeDetails: List<dynamic>.from(json["episodeDetails"].map((x) => x)),
    views: List<dynamic>.from(json["views"].map((x) => x)),
    likes: List<dynamic>.from(json["likes"].map((x) => x)),
    dislikes: List<dynamic>.from(json["dislikes"].map((x) => x)),
    shares: List<dynamic>.from(json["shares"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "episodeNumber": episodeNumber,
    "episodePoster": episodePoster,
    "videoUrl": videoUrl,
    "trailerUrl": trailerUrl,
    "episodeDetails": List<dynamic>.from(episodeDetails.map((x) => x)),
    "views": List<dynamic>.from(views.map((x) => x)),
    "likes": List<dynamic>.from(likes.map((x) => x)),
    "dislikes": List<dynamic>.from(dislikes.map((x) => x)),
    "shares": List<dynamic>.from(shares.map((x) => x)),
  };
}

class Book {
  final String id;
  final String title;
  final String description;
  final String bookPoster;
  final String bookUrl;
  final String creator;
  final List<BookDetail> bookDetails;
  final List<dynamic> views;
  final List<dynamic> likes;
  final List<dynamic> shares;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;

  Book({
    required this.id,
    required this.title,
    required this.description,
    required this.bookPoster,
    required this.bookUrl,
    required this.creator,
    required this.bookDetails,
    required this.views,
    required this.likes,
    required this.shares,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory Book.fromJson(Map<String, dynamic> json) => Book(
    id: json["_id"],
    title: json["title"],
    description: json["description"],
    bookPoster: json["bookPoster"],
    bookUrl: json["bookUrl"],
    creator: json["creator"],
    bookDetails: List<BookDetail>.from(json["bookDetails"].map((x) => BookDetail.fromJson(x))),
    views: List<dynamic>.from(json["views"].map((x) => x)),
    likes: List<dynamic>.from(json["likes"].map((x) => x)),
    shares: List<dynamic>.from(json["shares"].map((x) => x)),
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "description": description,
    "bookPoster": bookPoster,
    "bookUrl": bookUrl,
    "creator": creator,
    "bookDetails": List<dynamic>.from(bookDetails.map((x) => x.toJson())),
    "views": List<dynamic>.from(views.map((x) => x)),
    "likes": List<dynamic>.from(likes.map((x) => x)),
    "shares": List<dynamic>.from(shares.map((x) => x)),
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
    "__v": v,
  };
}

class BookDetail {
  final String cast;
  final String writerName;
  final String contentAdvisory;
  final List<String> tags;
  final List<String> genre;
  final List<String> languages;
  final String contentRating;

  BookDetail({
    required this.cast,
    required this.writerName,
    required this.contentAdvisory,
    required this.tags,
    required this.genre,
    required this.languages,
    required this.contentRating,
  });

  factory BookDetail.fromJson(Map<String, dynamic> json) => BookDetail(
    cast: json["cast"],
    writerName: json["writerName"],
    contentAdvisory: json["contentAdvisory"],
    tags: List<String>.from(json["tags"].map((x) => x)),
    genre: List<String>.from(json["genre"].map((x) => x)),
    languages: List<String>.from(json["languages"].map((x) => x)),
    contentRating: json["contentRating"],
  );

  Map<String, dynamic> toJson() => {
    "cast": cast,
    "writerName": writerName,
    "contentAdvisory": contentAdvisory,
    "tags": List<dynamic>.from(tags.map((x) => x)),
    "genre": List<dynamic>.from(genre.map((x) => x)),
    "languages": List<dynamic>.from(languages.map((x) => x)),
    "contentRating": contentRating,
  };
}