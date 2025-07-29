import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soulee/src/features/TrendingPage/application/trending_movies_cubit/trending_movies_cubit.dart';
import 'package:soulee/src/features/TrendingPage/presentation/components/movie_tab.dart';

class ActivityPage extends StatefulWidget {
  const ActivityPage({super.key});

  @override
  State<ActivityPage> createState() => _ActivityPageState();
}

class _ActivityPageState extends State<ActivityPage> {
  final List<String> categories = ['Movie', 'Music', 'Sports', 'News'];
  int selectedCategory = 0;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Fetch movies when page loads
    context.read<TrendingMoviesCubit>().fetchInitialMovies(languages: ['bn-BD', 'hi-IN', 'en-US']);
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200 &&
        selectedCategory == 0) {
      context.read<TrendingMoviesCubit>().fetchMoreMovies(languages: ['bn-BD', 'hi-IN', 'en-US']);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String selectedCategoryName = categories[selectedCategory];

    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F4),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF5F4),
        elevation: 0,
        title: const Text('Top Trending', style: TextStyle(color: Colors.black)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ListView(
          controller: _scrollController,
          children: [
            _buildCategoryTabs(),
            SizedBox(height: 16),
            Text("Top For You - $selectedCategoryName", style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
            SizedBox(height: 12.h),
            if (selectedCategoryName == 'Movie')
              // Movie Tab
              MovieTab()
            else
              _buildPlaceholderGrid(selectedCategoryName),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return Row(
      children: List.generate(categories.length, (index) {
        final isSelected = selectedCategory == index;
        return Padding(
          padding: const EdgeInsets.only(right: 12),
          child: GestureDetector(
            onTap: () {
              setState(() {
                selectedCategory = index;
              });

              if (index == 0) {
                context.read<TrendingMoviesCubit>().fetchInitialMovies(languages: ['en-US', 'hi-IN', 'bn-IN']);
              }
            },
            child: Text(
              categories[index],
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.red : Colors.grey,
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildPlaceholderGrid(String category) {
    final images = categoryImages[category] ?? [];
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 0.7,
      physics: const NeverScrollableScrollPhysics(),
      children: List.generate(images.length, (index) {
        return ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.asset(images[index], fit: BoxFit.cover));
      }),
    );
  }

  final Map<String, List<String>> categoryImages = {
    'Music': ['assets/images/movie1.png', 'assets/images/movie2.png'],
    'Sports': ['assets/images/movie3.png', 'assets/images/movie4.png'],
    'News': ['assets/images/movie1.png', 'assets/images/movie2.png'],
  };
}
