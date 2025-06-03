import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soulee/src/features/HomePage/reel_page_1.dart';
import 'package:soulee/src/features/HomePage/video_page.dart';


class ReelVideoPage extends StatelessWidget {
  const ReelVideoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              sectionHeader1("Reel"),
              const SizedBox(height: 8),
              // SizedBox(
              //   height: 180,
              //   child: ListView.separated(
              //     scrollDirection: Axis.horizontal,
              //     itemCount: 5,
              //     separatorBuilder: (_, __) => const SizedBox(width: 12),
              //     itemBuilder: (_, index) => MediaCard(
              //       image: 'assets/images/reel_${index + 1}.png',
              //       views: '4.3M',
              //       width: 120,
              //       height: 180,
              //     ),
              //   ),
              // ),
              const SizedBox(height: 20),
              sectionHeader2("Video"),
              const SizedBox(height: 12),
              // GridView.builder(
              //   shrinkWrap: true,
              //   physics: const NeverScrollableScrollPhysics(),
              //   itemCount: 7,
              //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              //     crossAxisCount: 2,
              //     crossAxisSpacing: 12,
              //     mainAxisSpacing: 12,
              //     childAspectRatio: 0.75,
              //   ),
              //   itemBuilder: (_, index) => MediaCard(
              //     image: 'assets/images/video_${index + 1}.png',
              //     views: '4.3M',
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
// For Reel

  Widget sectionHeader1(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        TextButton(
          onPressed: () {Get.to(ReelsPage1());},
          child: const Text("See More", style: TextStyle(color: Colors.grey)),
        ),
      ],
    );
  }
// For Video

  Widget sectionHeader2(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        TextButton(
          onPressed: () {Get.to(VideoPage());},
          child: const Text("See More", style: TextStyle(color: Colors.grey)),
        ),
      ],
    );
  }
}

class MediaCard extends StatelessWidget {
  final String image;
  final String views;
  final double? width;
  final double? height;

  const MediaCard({
    super.key,
    required this.image,
    required this.views,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: 8,
            left: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.remove_red_eye, color: Colors.white, size: 14),
                  const SizedBox(width: 4),
                  Text(
                    views,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
