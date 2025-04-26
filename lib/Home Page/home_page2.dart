import 'package:flutter/material.dart';
import 'business_page.dart'; // Import the BusinessPage file

class HomePage2 extends StatefulWidget {
  const HomePage2({super.key});

  @override
  State<HomePage2> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage2> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<String> zoneImages = [
    'assets/images/rectangle.png',
    'assets/images/rectangle.png',
  ];

  final List<Map<String, dynamic>> categories = [
    {
      "label": "Business",
      "color": Color(0xFFFF6B61),
      "iconPath": "assets/images/businessoutline.png",
    },
    {
      "label": "Discover",
      "color": Color(0xFF4FA7FF),
      "iconPath": "assets/images/discoverbold.png",
    },
    {
      "label": "Save life",
      "color": Color(0xFFB14DFF),
      "iconPath": "assets/images/healthandseftyoutline.png",
    },
    {
      "label": "Blood",
      "color": Color(0xFFFF9533),
      "iconPath": "assets/images/blooddropoutline.png",
    },
  ];

  final List<String> hypedImages = [
    'assets/images/rectangle1.png',
    'assets/images/rectangle2.png',
    'assets/images/rectangle1.png',
    'assets/images/rectangle2.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Image.asset(
          'assets/images/soulee.png',
          height: 34.85,
          width: 76,
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          Container(
            color: const Color(0xFFFFF5F4),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _navIcon('assets/images/home.png'),
                _navIcon('assets/images/runfast.png'),
                _navIcon('assets/images/group.png'),
                _navIcon('assets/images/chat.png'),
                _navIcon('assets/images/notification.png'),
                _navIcon('assets/images/menu.png'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Your Zones",
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
                height: 1.10,
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 200,
            width: 580,
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) => setState(() => _currentPage = index),
              itemCount: zoneImages.length,
              itemBuilder: (_, index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(zoneImages[index], fit: BoxFit.cover),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(zoneImages.length, (index) {
              bool isActive = index == _currentPage;
              return GestureDetector(
                onTap: () => _pageController.animateToPage(index,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: isActive ? 15 : 10,
                  height: isActive ? 15 : 10,
                  decoration: ShapeDecoration(
                    color: isActive
                        ? const Color(0xFFFF675C)
                        : const Color(0xFF898989),
                    shape: const OvalBorder(),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (_, index) {
                final cat = categories[index];
                return InkWell(
                  onTap: () {
                    if (cat['label'] == 'Business') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const BusinessPage(),
                        ),
                      );
                    }
                  },
                  child: Column(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: cat['color'],
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: Image.asset(
                            cat['iconPath'],
                            width: 26,
                            height: 26,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        cat['label'],
                        style: const TextStyle(
                          fontSize: 12,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Hyped",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: hypedImages.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.1,
            ),
            itemBuilder: (_, index) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(hypedImages[index], fit: BoxFit.cover),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _navIcon(String assetPath) {
    return IconButton(
      icon: Image.asset(assetPath, height: 32, width: 32),
      onPressed: () {},
    );
  }
}
