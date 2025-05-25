

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_carousel_slider/image_carousel_slider.dart';
import 'package:flutter_image_carousel_slider/list_image_view.dart';
import 'package:soulee/src/core/helpers/helpers.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';
import 'package:soulee/src/features/models/media_model.dart';



class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.mediaItems, required this.post});
  final List<MediaModel> mediaItems;

  final Post post;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5, top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundImage: CachedNetworkImageProvider(
                      post.postedBy.imageUrl.isEmpty
                          ? '"https://icons.iconarchive.com/icons/papirus-team/papirus-status/512/avatar-default-icon.png"'
                          : post.postedBy.imageUrl,
                    ),
                    minRadius: 30,
                  ),
                  SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(post.postedBy.name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      SizedBox(height: 5),
                      Row(children: [Icon(Icons.group), SizedBox(width: 5), Text(Helpers.getTimeAgo(post.postedAt))]),
                    ],
                  ),
                ],
              ),
              Icon(Icons.more_vert),
            ],
          ),
          SizedBox(height: 20),
          post.caption!.isNotEmpty
              ? Text(post.caption!, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400))
              : SizedBox.shrink(),
          SizedBox(height: 10),
          Wrap(spacing: 8, children: [for (var tag in post.tags) _buildTag(tag)]),
          SizedBox(height: 10),
          (post.attachment != null && post.attachment!.isNotEmpty)
              ? InkWell(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) {
                        return ImageListView(imageList: post.attachment!);
                      },
                    ),
                  );
                },
                child: ImageCarouselSlider(
                  items: post.attachment ?? [],
                  imageHeight: 300,
                  dotColor:
                      (post.attachment != null && post.attachment!.length > 1)
                          ? AppColors.primaryColor
                          : Colors.transparent,
                ),
              )
              : const SizedBox.shrink(),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
          ),
        ],
      ),
    );
  }
}


Widget _buildTag(String text) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(color: Colors.redAccent.shade100, borderRadius: BorderRadius.circular(20)),
    child: Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500, letterSpacing: 1.1)),
  );
}

