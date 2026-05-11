class Book {
  final String title;
  final String bookImg;
  final String localPath;
  final String introduction;
  final List<String> cast;
  final String director;
  final String writer;
  final String imdbRating;
  final String duration;
  final String releaseDate;
  final List<String> genres;
  final List<String> languages;
  final List<String> subtitles;
  final List<String> tags; // e.g., ['18+', 'HD', 'HDR', 'HDR10+']
  final List<String> trailers; // List of YouTube video IDs
  final List<String> seasons; // List of season names
  final List<String> episodes; // List of episode titles

  Book({
    required this.title,
    required this.bookImg,
    required this.localPath,
    required this.introduction,
    required this.cast,
    required this.director,
    required this.writer,
    required this.imdbRating,
    required this.duration,
    required this.releaseDate,
    required this.genres,
    required this.languages,
    required this.subtitles,
    required this.tags,
    required this.trailers,
    required this.seasons,
    required this.episodes,
  });
}