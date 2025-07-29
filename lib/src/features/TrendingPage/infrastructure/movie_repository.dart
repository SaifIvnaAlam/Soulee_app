import 'package:soulee/src/core/helpers/dio_helper.dart';
import 'package:soulee/src/features/TrendingPage/domain/interface/i_movie_repository.dart';
import 'package:soulee/src/features/TrendingPage/domain/models/movie_model.dart';

class MovieRepository implements IMovieRepository {
  // TODO: Move to a secure place
  final tmdbToken =
      'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJlNTFhNzFhZGRiNzVjZDM5OTAwOTViMDNkODlmM2RhMyIsIm5iZiI6MTc0ODg1ODYxMi4zMDQsInN1YiI6IjY4M2Q3NmY0OTk0ZTgxMjZiZTdiYWFkOSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.ky6QLO1HklNX_KFKtMgG5wzsEhtLO-Cw_eXMZ1qL-aM';

  @override
  Future<List<Movie>> getPopularMovies({int page = 1, List<String> languages = const ['en-US']}) async {
    try {
      final List<Movie> allMovies = [];

      for (final lang in languages) {
        final response = await DioHelper.get(
          'https://api.themoviedb.org/3/movie/popular',
          queryParams: {'language': lang, 'page': page, 'adult': false},
          headers: {'Authorization': 'Bearer $tmdbToken'},
        );

        final results = response['results'] as List<dynamic>;
        allMovies.addAll(results.map((item) => Movie.fromJson(item)));
      }

      // remove duplicates based on ID
      final uniqueMovies = {for (var movie in allMovies) movie.id: movie}.values.toList();

      return uniqueMovies;
    } catch (e) {
      print(e);
      return [];
    }
  }

  Future<List<Movie>> searchMovies(String title) async {
    try {
      final response = await DioHelper.get(
        'https://api.themoviedb.org/3/search/movie',
        queryParams: {'query': title, 'language': 'en-US', 'page': 1},
        headers: {'Authorization': 'Bearer $tmdbToken'},
      );

      final results = response['results'] as List<dynamic>;
      return results.map((item) => Movie.fromJson(item)).toList();
    } catch (e) {
      print(e);
      return [];
    }
  }
}
