import 'package:soulee/src/features/TrendingPage/domain/models/movie_model.dart';

abstract class IMovieRepository {
  Future<List<Movie>> getPopularMovies();
}
