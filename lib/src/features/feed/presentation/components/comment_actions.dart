import 'package:flutter/material.dart';
import 'package:soulee/src/core/helpers/helpers.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/feed/domain/models/comment.dart';
import 'package:soulee/src/features/feed/domain/models/reaction.dart';
import 'package:soulee/src/features/feed/presentation/components/post_action.dart';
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
          style: TextStyle(fontSize: 12, fontFamily: 'Poppins', color: Colors.grey[700]),
        ),
        ReactButtonComment(postId: widget.postId, comment: widget.comment, currentReaction: myReaction),
        GestureDetector(
          onTap: widget.onReplyTap,
          child: PostAction(svgIcon: Assets.commentIconSvg, count: commentCount.toString(), isSmall: true),
        ),
      ],
    );
  }
}
