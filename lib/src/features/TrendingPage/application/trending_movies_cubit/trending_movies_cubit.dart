import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/features/TrendingPage/application/trending_movies_cubit/trending_movies_state.dart';
import 'package:soulee/src/features/TrendingPage/infrastructure/movie_repository.dart';

class TrendingMoviesCubit extends Cubit<TrendingMoviesState> {
  final MovieRepository movieRepository;

  TrendingMoviesCubit(this.movieRepository) : super(TrendingMoviesState());

  Future<void> fetchInitialMovies({List<String> languages = const ['en-US']}) async {
    emit(state.copyWith(isLoading: true, currentPage: 1));
    try {
      final movies = await movieRepository.getPopularMovies(page: 1, languages: languages);
      emit(state.copyWith(isLoading: false, movies: movies, hasMore: movies.isNotEmpty, currentPage: 1));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> fetchMoreMovies({List<String> languages = const ['en-US']}) async {
    if (state.isLoadingMore || !state.hasMore) return;

    emit(state.copyWith(isLoadingMore: true));
    try {
      final nextPage = state.currentPage + 1;
      final moreMovies = await movieRepository.getPopularMovies(page: nextPage, languages: languages);

      emit(
        state.copyWith(
          isLoadingMore: false,
          movies: [...state.movies, ...moreMovies],
          hasMore: moreMovies.isNotEmpty,
          currentPage: nextPage,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoadingMore: false, error: e.toString()));
    }
  }
}
