import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
  PostActions({super.key, required this.postId, this.onBindingTap});

  final String postId;
  final VoidCallback? onBindingTap;

  @override
  Widget build(BuildContext context) {
    final post = context.select<PostsCubit, Post?>((cubit) => cubit.state[postId]);

    if (post == null) return SizedBox();

    return Row(
      spacing: 8.w,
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
              count: '${post.commentCount}',
            ),
          ),
        ),
        // SizedBox(width: 38.w),
        Spacer(),
        PostAction(svgIcon: Assets.sponsorIconSvg, iconColor: AppColors.black, count: ""),
        if (onBindingTap != null)
          GestureDetector(
            onTap: onBindingTap,
            child: PostAction(svgIcon: Assets.tagIconSvg, iconColor: AppColors.black, count: ""),
          ),
        GestureDetector(
          onTap: () {
            Helpers.sharePost(post);
          },
          child: PostAction(svgIcon: Assets.shareIconSvg, iconColor: AppColors.black, count: ""),
        ),
      ],
    );
  }
}

//TODO
//binded post disable bind button (test)
//privacy same as original post (test)
//original post reaction/comment
//notification (test)
//react/comment notification to original owner
