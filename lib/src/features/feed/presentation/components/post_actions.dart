
import 'package:flutter/material.dart';
import 'package:soulee/src/core/helpers/helpers.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/auth/presentation/components/flower_button.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';
import 'package:soulee/src/features/feed/presentation/components/post_action.dart';

class PostActions extends StatefulWidget {
  PostActions({super.key, required this.post});

  Post post;

  @override
  State<PostActions> createState() => _PostActionsState();
}

class _PostActionsState extends State<PostActions> {
  String? myReaction;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            ReactButton(
              currentReaction: myReaction,
              onReact: (reaction) {
                setState(() {
                  setState(() => myReaction = reaction);
                });
                // Save to backend (e.g., add to post.flowers)
              },
            ),

            SizedBox(width: 10),
            PostAction(svgIcon: Assets.commentIconSvg, count: "1"),
          ],
        ),
        Row(
          children: [
            // PostAction(svgIcon: Assets.sponsorIconSvg, count: "1"),
            SizedBox(width: 10),
            GestureDetector(
              onTap: () {
                Helpers.sharePost(widget.post);
              },
              child: PostAction(svgIcon: Assets.shareIconSvg, count: ""),
            ),
          ],
        ),
      ],
    );
  }
}
