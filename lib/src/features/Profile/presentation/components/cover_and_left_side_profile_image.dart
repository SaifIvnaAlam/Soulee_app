import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:soulee/src/core/utility/app_colors.dart';

import 'package:soulee/src/features/feed/presentation/components/app_image_viewer.dart';

import '../../../auth/domain/models/user.dart';

class CoverAndLeftSideProfileImage extends StatelessWidget {
  final Userx user;

  const CoverAndLeftSideProfileImage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Cover image
        AppImageViewer(user.coverImageUrl ?? "", height: 225, width: double.infinity, fit: BoxFit.cover),

        // Profile row (profile + info)
        Positioned(
          bottom: -50,
          left: 16,
          right: 16,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Profile picture
              Hero(
                tag: user.uuid,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: CircleAvatar(radius: 45, backgroundImage: CachedNetworkImageProvider(user.imageUrl)),
                ),
              ),

              const SizedBox(width: 16),

              // Name, stats, follow button
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    double maxWidth = constraints.maxWidth;

                    // Adjust font size based on screen width
                    double fontSize =
                        maxWidth > 250
                            ? 20
                            : maxWidth > 200
                            ? 18
                            : 16;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          user.name,
                          style: TextStyle(
                            fontSize: fontSize,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryColor,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '5.9M likes • 17M followers',
                          style: TextStyle(fontSize: 14, color: AppColors.black),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    );
                  },
                ),
              ),

              OutlinedButton(
                onPressed: () {
                  // Follow logic
                },
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  side: BorderSide(color: AppColors.primaryColor),
                  backgroundColor: AppColors.primaryColor.withAlpha(50),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                child: Text('Follow', style: TextStyle(color: AppColors.primaryColor, fontWeight: FontWeight.w500)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
