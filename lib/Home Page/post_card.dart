import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  final String profileImage;
  final String userName;
  final String timeAgo;
  final String content;
  final List<String> tags;
  final String postImage;
  final int likes;
  final int comments;
  final int shares;

  const PostCard({
    super.key,
    required this.profileImage,
    required this.userName,
    required this.timeAgo,
    required this.content,
    required this.tags,
    required this.postImage,
    required this.likes,
    required this.comments,
    required this.shares,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User info row
            Row(
              children: [
                CircleAvatar(backgroundImage: AssetImage(profileImage), radius: 20),
                const SizedBox(width: 10),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(userName, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(timeAgo, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ]),
                const Spacer(),
                const Icon(Icons.more_vert),
              ],
            ),
            const SizedBox(height: 10),

            // Post content
            Text(content),

            // Tags
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              children: tags.map((tag) {
                return Chip(
                  backgroundColor: const Color(0xFFFEEAEA),
                  label: Text(tag, style: const TextStyle(color: Colors.red)),
                );
              }).toList(),
            ),

            // Image
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(postImage, fit: BoxFit.cover),
            ),

            // Reactions
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.favorite, color: Colors.red.shade400),
                const SizedBox(width: 4),
                Text(likes.toString()),
                const SizedBox(width: 16),
                Icon(Icons.comment, color: Colors.grey),
                const SizedBox(width: 4),
                Text(comments.toString()),
                const SizedBox(width: 16),
                Icon(Icons.send, color: Colors.grey),
                const SizedBox(width: 4),
                Text(shares.toString()),
                const Spacer(),
                const Icon(Icons.bookmark_border),
              ],
            )
          ],
        ),
      ),
    );
  }
}
