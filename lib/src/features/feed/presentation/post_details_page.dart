import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';
import 'package:soulee/src/features/feed/presentation/components/post_actions.dart';
import 'package:soulee/src/features/feed/presentation/components/post_card.dart';
import 'package:soulee/src/features/feed/presentation/components/post_card.dart';

class PostDetailsPage extends StatelessWidget {
  PostDetailsPage({super.key, required this.post});
  static const String route = 'post_details_page';
  Post post;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("POST", style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.w800, fontSize: 18)),
        centerTitle: true,
        leading: Center(
          child: GestureDetector(
            onTap: () {
              context.pop();
            },
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(color: AppColors.primaryColor, borderRadius: BorderRadius.circular(50)),
              child: Center(child: Text("<", style: TextStyle(color: Colors.white, fontSize: 30))),
            ),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                CircleAvatar(),
                Column(children: [Text(post.postedBy.name), Text(post.postedAt)]),
              ],
            ),
          ),
          SizedBox(height: 20),
          Padding(padding: const EdgeInsets.all(8.0), child: Text(post.caption!)),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // _PostAction(icon: Icons.abc, count: "1"),
              Row(children: [SizedBox(width: 10), PostAction(svgIcon: Assets.commentIconSvg, count: "1")]),
              Row(
                children: [
                  PostAction(svgIcon: sponsorIconSvg, count: "1"),
                  SizedBox(width: 10),
                  PostAction(svgIcon: shareIconSvg, count: "1"),
                ],
              ),
            ],
          ),
          SizedBox(height: 20),
          Divider(thickness: 2),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text("COMMENTS", style: TextStyle(fontWeight: FontWeight.w800)), Text("Recent")],
          ),
          Spacer(),
          Container(
            color: AppColors.primaryColor,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Input Row
                Row(
                  children: [
                    // Text input
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                decoration: const InputDecoration(
                                  hintText: 'Type your comment here...',
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                            const Icon(Icons.add, color: Colors.grey),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Send Button
                    Container(
                      height: 40,
                      width: 40,
                      decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.red),
                      child: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
