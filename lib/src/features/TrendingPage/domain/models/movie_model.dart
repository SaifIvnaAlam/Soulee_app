class Movie {
  final int id;
  final String title;
  final String originalTitle;
  final String overview;
  final String posterPath;
  final String backdropPath;
  final List<int> genreIds;
  final bool adult;
  final String originalLanguage;
  final String releaseDate;
  final double voteAverage;
  final int voteCount;
  final bool video;
  final double popularity;
  final String mediaType;

  Movie({
    required this.id,
    required this.title,
    required this.originalTitle,
    required this.overview,
    required this.posterPath,
    required this.backdropPath,
    required this.genreIds,
    required this.adult,
    required this.originalLanguage,
    required this.releaseDate,
    required this.voteAverage,
    required this.voteCount,
    required this.video,
    required this.popularity,
    required this.mediaType,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'],
      title: json['title'] ?? '',
      originalTitle: json['original_title'] ?? '',
      overview: json['overview'] ?? '',
      posterPath: json['poster_path'] ?? '',
      backdropPath: json['backdrop_path'] ?? '',
      genreIds: List<int>.from(json['genre_ids'] ?? []),
      adult: json['adult'] ?? false,
      originalLanguage: json['original_language'] ?? '',
      releaseDate: json['release_date'] ?? '',
      voteAverage: (json['vote_average'] ?? 0).toDouble(),
      voteCount: json['vote_count'] ?? 0,
      video: json['video'] ?? false,
      popularity: (json['popularity'] ?? 0).toDouble(),
      mediaType: json['media_type'] ?? '',
    );
  }
}
