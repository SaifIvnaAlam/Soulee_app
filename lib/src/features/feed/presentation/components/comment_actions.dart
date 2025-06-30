import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soulee/src/core/helpers/helpers.dart';
import 'package:soulee/src/features/feed/domain/models/comment.dart';
import 'package:soulee/src/features/feed/domain/models/reaction.dart';
import 'package:soulee/src/features/feed/presentation/components/react_button_comment.dart';

class CommentActions extends StatefulWidget {
  const CommentActions({super.key, required this.comment, required this.postId, this.onReplyTap});

  final String postId;
  final Comment comment;
  final VoidCallback? onReplyTap;

  @override
  State<CommentActions> createState() => _CommentActionsState();
}

class _CommentActionsState extends State<CommentActions> {
  Reaction? myReaction;

  @override
  Widget build(BuildContext context) {
    if (widget.comment.currentUserReaction != null) {
      myReaction = widget.comment.currentUserReaction;
    }
    int commentCount = int.tryParse(widget.comment.commentCount.toString()) ?? 0;

    return Row(
      spacing: 8,
      children: [
        Text(
          Helpers.getTimeAgo(widget.comment.createdAt.toString(), isShort: true),
          style: TextStyle(fontSize: 12.sp, fontFamily: 'Poppins', color: Colors.grey[700]),
        ),
        Container(
          height: 6,
          width: 6,
          decoration: BoxDecoration(color: Colors.grey, borderRadius: BorderRadius.circular(5)),
        ),
        ReactButtonComment(postId: widget.postId, comment: widget.comment, currentReaction: myReaction),
        InkWell(
          onTap: widget.onReplyTap,
          borderRadius: BorderRadius.circular(55),
          // child: PostAction(svgIcon: Assets.commentIconSvg, count: commentCount.toString(), isSmall: true),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              spacing: 6,
              children: [
                Icon(Icons.chat_outlined, color: Colors.grey, size: 18),
                Text(commentCount.toString(), style: TextStyle(color: Colors.grey[700])),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
