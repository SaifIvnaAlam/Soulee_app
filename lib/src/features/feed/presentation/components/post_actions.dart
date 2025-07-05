import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:soulee/src/core/helpers/helpers.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/feed/application/posts_cubit.dart';
import 'package:soulee/src/features/feed/presentation/components/react_button.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';
import 'package:soulee/src/features/feed/presentation/components/post_action.dart';
import 'package:soulee/src/features/feed/presentation/post_details_page.dart';

class PostActions extends StatelessWidget {
  PostActions({super.key, required this.postId});

  final String postId;

  @override
  Widget build(BuildContext context) {
    final post = context.select<PostsCubit, Post?>((cubit) => cubit.state[postId]);

    if (post == null) return SizedBox();

    final commentCount = int.tryParse(post.commentCount.toString()) ?? 0;

    return Row(
      spacing: 4,
      children: [
        Expanded(child: ReactButton(post: post)),
        Expanded(
          child: GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              context.pushNamed(PostDetailsPage.route, pathParameters: {'id': post.id}, extra: post);
            },
            child: PostAction(
              svgIcon: Assets.commentIconSvg,
              iconColor: AppColors.black,
              count: commentCount.toString(),
            ),
          ),
        ),
        SizedBox(width: 6),
        Expanded(child: PostAction(svgIcon: Assets.sponsorIconSvg, iconColor: AppColors.black, count: "")),
        Expanded(child: PostAction(svgIcon: Assets.tagIconSvg, iconColor: AppColors.black, count: "")),
        Expanded(
          child: GestureDetector(
            onTap: () {
              Helpers.sharePost(post);
            },
            child: PostAction(svgIcon: Assets.shareIconSvg, iconColor: AppColors.black, count: ""),
          ),
        ),
      ],
    );
  }
}
