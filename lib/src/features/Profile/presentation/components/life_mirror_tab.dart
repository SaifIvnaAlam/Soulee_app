import 'package:flutter/material.dart';
import 'package:soulee/src/features/Profile/presentation/song_movie_search_page.dart';

class LifeMirrorTab extends StatelessWidget {
  const LifeMirrorTab({super.key, required this.selectedCategoryName, required this.images});
  final String selectedCategoryName;
  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return selectedCategoryName == "Life Mirror"
        ? Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => SongMovieSearch(searchType: 'song')));
                    },
                    child: const Text("Songs"),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => SongMovieSearch(searchType: 'movie')));
                    },
                    child: const Text("Movies"),
                  ),
                ),
              ),
            ],
          ),
        )
        : ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.all(16),
          children: [
            SizedBox(
              height: 220,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: images.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: AspectRatio(aspectRatio: 0.7, child: Image.asset(images[index], fit: BoxFit.cover)),
                  );
                },
              ),
            ),
          ],
        );
  }
}
