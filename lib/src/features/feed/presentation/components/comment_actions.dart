import 'package:flutter/material.dart';
import 'package:soulee/src/core/helpers/helpers.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/feed/domain/models/comment.dart';
import 'package:soulee/src/features/feed/domain/models/reaction.dart';
import 'package:soulee/src/features/feed/presentation/components/react_button.dart';
import 'package:soulee/src/features/feed/presentation/components/post_action.dart';
import 'package:soulee/src/features/feed/presentation/components/react_button_comment.dart';

class CommentActions extends StatefulWidget {
  const CommentActions({
    super.key,
    required this.comment,
    required this.postId,
  });

  final String postId;
  final Comment comment;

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
    int commentCount =
        int.tryParse(widget.comment.commentCount.toString()) ?? 0;

    return Row(
      spacing: 8,
      children: [
        Text(Helpers.getTimeAgo(widget.comment.createdAt.toString())),
        ReactButtonComment(
          postId: widget.postId,
          comment: widget.comment,
          currentReaction: myReaction,
        ),
        GestureDetector(
          onTap: () {
            //expand reply list
          },
          child: PostAction(
            svgIcon: Assets.commentIconSvg,
            count: commentCount.toString(),
          ),
        ),

        // Image.asset(
        //   reactions[0].icon,
        //   height: 16,
        // ),
        // const SizedBox(width: 4),
        // Text(
        //   "24",
        //   style: TextStyle(
        //     color: Colors.grey[600],
        //     fontSize: 12,
        //   ),
        // ),
        // const SizedBox(width: 10),
        // Image.asset(
        //   'assets/icons/reply.png',
        //   height: 16,
        // ),
        // const SizedBox(width: 4),
        // Text(
        //   "2",
        //   style: TextStyle(
        //     color: Colors.grey[600],
        //     fontSize: 12,
        //   ),
        // ),
      ],
    );
  }
}
