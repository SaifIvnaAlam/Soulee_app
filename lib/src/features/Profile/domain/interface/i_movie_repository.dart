import 'package:soulee/src/features/Profile/domain/models/movie_model.dart';

abstract class IMovieRepository {
  Future<List<Movie>> getPopularMovies();
}
