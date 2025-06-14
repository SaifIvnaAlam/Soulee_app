import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/feed/presentation/components/app_image_viewer.dart';

class AppCarouselSlider extends StatelessWidget {
  final List<String> items;
  final double imageHeight;

  const AppCarouselSlider({super.key, required this.items, this.imageHeight = 300});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return SizedBox(height: imageHeight, child: Center(child: Text("No images available")));
    }

    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: imageHeight,
            viewportFraction: 1.0,
            enableInfiniteScroll: false,
            enlargeCenterPage: false,
          ),
          items:
              items.map((url) {
                return Builder(
                  builder: (BuildContext context) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(10.0),
                      child: AppImageViewer(url, height: imageHeight, width: double.infinity, fit: BoxFit.fitWidth),
                    );
                  },
                );
              }).toList(),
        ),
        if (items.length > 1)
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(items.length, (index) {
                return Container(
                  width: 6.0,
                  height: 6.0,
                  margin: EdgeInsets.symmetric(horizontal: 2.0),
                  decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.primaryColor),
                );
              }),
            ),
          ),
      ],
    );
  }
}
