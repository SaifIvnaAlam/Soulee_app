import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ActivityPage extends StatefulWidget {
  const ActivityPage({super.key});

  @override
  State<ActivityPage> createState() => _ActivityPageState();
}

class _ActivityPageState extends State<ActivityPage> {
  final List<String> categories = ['Movie', 'Music', 'Sports', 'News'];
  int selectedCategory = 0;

  final Map<String, List<String>> categoryImages = {
    'Movie': [
      'assets/images/movie1.png',
      'assets/images/movie2.png',
      'assets/images/movie3.png',
      'assets/images/movie4.png',
    ],
    'Music': [
      'assets/images/movie4.png',
      'assets/images/movie3.png',
      'assets/images/movie2.png',
      'assets/images/movie1.png',
    ],
    'Sports': [
      'assets/images/movie2.png',
      'assets/images/movie1.png',
      'assets/images/movie4.png',
      'assets/images/movie3.png',
    ],
    'News': [
      'assets/images/movie1.png',
      'assets/images/movie4.png',
      'assets/images/movie2.png',
      'assets/images/movie3.png',
    ],
  };

  @override
  Widget build(BuildContext context) {
    final String selectedCategoryName = categories[selectedCategory];
    final List<String> images = categoryImages[selectedCategoryName]!;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F4),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF5F4),
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text('Top Trending', style: TextStyle(color: Colors.black)),
        centerTitle: false,
      ),
      body: Stack(
        children: [
          // Main content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ListView(
              children: [
                _buildCategoryTabs(),
                SizedBox(height: 16),
                Text(
                  "Top For You - $selectedCategoryName",
                  style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                GridView.count(
                  shrinkWrap: true,
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.7,
                  physics: const NeverScrollableScrollPhysics(),
                  children: List.generate(images.length, (index) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(images[index], fit: BoxFit.cover),
                    );
                  }),
                ),
              ],
            ),
          ),

          // Coming Soon Overlay
          Container(
            color: Colors.white.withOpacity(0.92),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.lock_clock, size: 64, color: Colors.grey),
                  SizedBox(height: 12),
                  Text(
                    "Coming Soon",
                    style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold, color: Colors.black54),
                  ),
                  SizedBox(height: 8),
                  Text("This feature is under development.", style: TextStyle(fontSize: 14.sp, color: Colors.black45)),
                ],
              ),
            ),
          ),
        ],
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
}
