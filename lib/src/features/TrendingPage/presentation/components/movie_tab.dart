import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/TrendingPage/application/trending_movies_cubit/trending_movies_cubit.dart';
import 'package:soulee/src/features/TrendingPage/application/trending_movies_cubit/trending_movies_state.dart';
import 'package:soulee/src/features/feed/presentation/components/app_image_viewer.dart';

class MovieTab extends StatefulWidget {
  const MovieTab({super.key});

  @override
  State<MovieTab> createState() => _MovieTabState();
}

class _MovieTabState extends State<MovieTab> {
  final Map<int, String> genreMap = {
    28: "Action",
    12: "Adventure",
    16: "Animation",
    35: "Comedy",
    80: "Crime",
    99: "Documentary",
    18: "Drama",
    10751: "Family",
    14: "Fantasy",
    36: "History",
    27: "Horror",
    10402: "Music",
    9648: "Mystery",
    10749: "Romance",
    878: "Science Fiction",
    10770: "TV Movie",
    53: "Thriller",
    10752: "War",
    37: "Western",
  };

  List<String> genreNamesFromIds(List<int> ids) {
    return ids.map((id) => genreMap[id]).whereType<String>().toList();
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(top: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$label: ", style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600)),
          Expanded(child: Text(value, style: TextStyle(fontSize: 12.sp))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TrendingMoviesCubit, TrendingMoviesState>(
      builder: (context, state) {
        if (state.isLoading && state.movies.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.error != null) {
          return Center(child: Text("Error: ${state.error}"));
        }
        if (state.movies.isEmpty) {
          return const Center(child: Text("No movies found."));
        }

        return Column(
          children: [
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: state.movies.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.7,
              ),
              itemBuilder: (context, index) {
                final movie = state.movies[index];
                final imageUrl = 'https://image.tmdb.org/t/p/w500${movie.posterPath}';
                return GestureDetector(
                  onTap: () {
                    final genres = genreNamesFromIds(movie.genreIds).join(', ');

                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog.adaptive(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          contentPadding: const EdgeInsets.all(16),
                          title: Text(movie.title),
                          content: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Center(
                                    child: AppImageViewer(
                                      'https://image.tmdb.org/t/p/w500${movie.posterPath}',
                                      height: 300,
                                      width: 200,
                                      fit: BoxFit.fitWidth,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 12),
                                Text(movie.overview, textAlign: TextAlign.justify, style: TextStyle(fontSize: 12.sp)),
                                const SizedBox(height: 12),
                                _infoRow("Genres", genres),
                                _infoRow("Release Date", movie.releaseDate),
                                _infoRow("Language", movie.originalLanguage.toUpperCase()),
                                _infoRow("Rating", "${movie.voteAverage}/10"),
                                _infoRow("Votes", movie.voteCount.toString()),
                                _infoRow("Popularity", movie.popularity.toStringAsFixed(2)),
                              ],
                            ),
                          ),
                          actions: [TextButton(onPressed: () => context.pop(), child: const Text("Close"))],
                        );
                      },
                    );
                  },

                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child:
                        imageUrl != null
                            ? AppImageViewer(imageUrl, fit: BoxFit.cover)
                            : Container(color: AppColors.gray200, child: const Center(child: Text("No Image"))),
                  ),
                );
              },
            ),
            if (state.isLoadingMore)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Center(child: CircularProgressIndicator()),
              ),
          ],
        );
      },
    );
  }
}
