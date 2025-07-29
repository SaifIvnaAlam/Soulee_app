import 'package:soulee/src/features/TrendingPage/domain/models/movie_model.dart';

class PopularMoviesResponse {
  final int page;
  final List<Movie> results;

  PopularMoviesResponse({required this.page, required this.results});

  factory PopularMoviesResponse.fromJson(Map<String, dynamic> json) {
    return PopularMoviesResponse(
      page: json['page'],
      results: (json['results'] as List<dynamic>).map((item) => Movie.fromJson(item)).toList(),
    );
  }
}
