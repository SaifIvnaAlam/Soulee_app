import 'package:flutter/material.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/feed/domain/models/comment.dart';
import 'package:soulee/src/features/feed/presentation/components/comment_actions.dart';

class CommentTile extends StatelessWidget {
  const CommentTile({
    super.key,
    required this.comment,
    required this.postId,
    this.onReplyTap,
    required this.isReplying,
  });
  final Comment comment;
  final String postId;
  final VoidCallback? onReplyTap;
  final bool isReplying;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withValues(alpha: isReplying ? 0.15 : 0),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(backgroundImage: NetworkImage(comment.userProfileUrl ?? ""), radius: 18),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(comment.userName, style: const TextStyle(fontWeight: FontWeight.w600)),
                  Text(comment.text),
                  const SizedBox(height: 4),
                  CommentActions(postId: postId, comment: comment, onReplyTap: onReplyTap),
                ],
              ),
            ),
            Icon(Icons.more_vert, size: 18, color: Colors.grey[600]),
          ],
        ),
      ),
    );
  }
}
