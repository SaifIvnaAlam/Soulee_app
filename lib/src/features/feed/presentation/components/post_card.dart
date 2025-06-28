import 'package:flutter/material.dart';
import 'package:soulee/src/features/components/app_audio_player.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';
import 'package:soulee/src/features/feed/presentation/components/app_carousel_slider.dart';
import 'package:soulee/src/features/feed/presentation/components/posted_by_info.dart';
import 'package:soulee/src/features/feed/presentation/components/video_player.dart';
import 'package:soulee/src/features/models/media_model.dart';

class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.mediaItems, required this.post});
  final List<MediaModel> mediaItems;

  final Post post;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5, top: 26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              PostedByInfo(post: post),
              PopupMenuButton<String>(
                color: Colors.white,
                icon: const Icon(Icons.more_vert),
                onSelected: (value) {
                  switch (value) {
                    case 'delete':
                      print('Delete post ${post.id}');
                      break;
                    case 'report':
                      print('Report post ${post.id}');
                      break;
                  }
                },
                itemBuilder:
                    (context) => [
                      const PopupMenuItem(value: 'delete', child: Text('Delete')),
                      const PopupMenuItem(value: 'report', child: Text('Report')),
                    ],
              ),
            ],
          ),

          SizedBox(height: 20),
          post.caption!.isNotEmpty
              ? SelectableText(post.caption!, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400))
              : SizedBox.shrink(),
          SizedBox(height: 10),
          Wrap(spacing: 8, children: [for (var tag in post.tags) _buildTag(tag)]),
          SizedBox(height: 10),
          (post.attachment != null && post.attachment!.isNotEmpty)
              ? (post.isVideo == true)
                  ? VideoPlayerWidget(videoUrl: post.attachment!.first)
                  : (post.isAudio == true)
                  ? AppAudioPlayer(sourceUrl: post.attachment!.first, isSender: false)
                  : AppCarouselSlider(items: post.attachment!)
              : const SizedBox.shrink(),
          // SizedBox(height: 10),
          // Row(mainAxisAlignment: MainAxisAlignment.spaceBetween),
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
