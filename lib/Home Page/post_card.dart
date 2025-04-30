import 'package:flutter/material.dart';
import '../models/media_model.dart';
import '../widgets/media_widgets.dart';

class PostCard extends StatelessWidget {
  final String profileImage;
  final String userName;
  final String timeAgo;
  final String content;
  final MediaModel media;
  final int likes;
  final int comments;
  final int shares;

  const PostCard({
    super.key,
    required this.profileImage,
    required this.userName,
    required this.timeAgo,
    required this.content,
    required this.media,
    required this.likes,
    required this.comments,
    required this.shares,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              CircleAvatar(
                backgroundImage: AssetImage(profileImage),
                radius: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userName,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      timeAgo,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.more_vert),
            ],
          ),
        ),

        // Media content
        MediaDisplayWidget(media: media),

        // Action icons row
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              Icon(Icons.favorite_border, size: 26),
              const SizedBox(width: 16),
              Icon(Icons.mode_comment_outlined, size: 24),
              const SizedBox(width: 16),
              Icon(Icons.send, size: 22),
              const Spacer(),
              Icon(Icons.bookmark_border, size: 24),
            ],
          ),
        ),

        // Likes text
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'Liked by user123 and ${likes - 1} others',
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),

        const SizedBox(height: 6),

        // Caption with RichText
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: userName,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                    fontSize: 14,
                  ),
                ),
                const TextSpan(text: '  '),
                TextSpan(
                  text: content,
                  style: const TextStyle(
                    fontWeight: FontWeight.normal,
                    color: Colors.black,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 6),

        // View comments line
        if (comments > 0)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              'View all $comments comments',
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
            ),
          ),

        const SizedBox(height: 10),
      ],
    );
  }
}
