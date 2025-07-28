import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_snackbar.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/feed/presentation/components/app_carousel_slider.dart';
import 'package:soulee/src/features/feed/presentation/components/feed_audio_player.dart';
import 'package:soulee/src/features/feed/presentation/components/posted_by_info.dart';
import 'package:soulee/src/features/feed/presentation/components/video_player.dart';

class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.post});

  final Post post;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5, top: 26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              PostedByInfo(post: post),
              IconButton(
                onPressed: () {
                  _actionsBottomSheet(context);
                },
                icon: const Icon(Icons.more_vert),
              ),
              // PopupMenuButton<String>(
              //   color: Colors.white,
              //   icon: const Icon(Icons.more_vert),
              //   onSelected: (value) {
              //     switch (value) {
              //       case 'delete':
              //         print('Delete post ${post.id}');
              //         break;
              //       case 'report':
              //         print('Report post ${post.id}');
              //         break;
              //     }
              //   },
              //   itemBuilder:
              //       (context) => [
              //         // const PopupMenuItem(value: 'delete', child: Text('Delete')),
              //         const PopupMenuItem(value: 'report', child: Text('Report')),
              //       ],
              // ),
            ],
          ),
          const SizedBox(height: 10),
          if (post.caption!.isNotEmpty) ...[
            SelectableText(post.caption!, style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w400)),
            const SizedBox(height: 10),
          ],
          if (post.tags.isNotEmpty) ...[
            Wrap(spacing: 8, children: [for (var tag in post.tags) _buildTag(tag)]),
            const SizedBox(height: 10),
          ],
          SizedBox(height: 10),
          (post.attachment != null && post.attachment!.isNotEmpty)
              ? (post.isVideo == true)
                  ? VideoPlayerWidget(videoUrl: post.attachment!.first)
                  : (post.isAudio == true)
                  ? _buildAudioPlayer()
                  : AppCarouselSlider(items: post.attachment!)
              : const SizedBox.shrink(),
          if (post.bindedPostId != null)
            DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(width: 0.65, color: AppColors.gray, strokeAlign: 10),
                borderRadius: BorderRadius.circular(10),
              ),
              child: PostCard(post: post.bindedPost!),
            ),
          // if (post.bindedPostId != null) Text(post.bindedPostId.toString()),
          // SizedBox(height: 10),
          // Row(mainAxisAlignment: MainAxisAlignment.spaceBetween),
        ],
      ),
    );
  }

  _actionsBottomSheet(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      showDragHandle: true,
      backgroundColor: AppColors.grayLight,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.fromLTRB(26.r, 0, 26.r, 26.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 20,
            children: [
              _buildBottomSheetItems(
                children: [
                  _buildIconTextTile(
                    onTap: () {
                      context.pop();
                      AppSnackbar.show(context, message: 'Comming soon!');
                    },
                    text: 'Copy',
                    icon: Assets.copySvg,
                  ),
                  _buildIconTextTile(
                    onTap: () {
                      context.pop();
                      AppSnackbar.show(context, message: 'Comming soon!');
                    },
                    text: 'Save',
                    subText: 'Add this to your saved items',
                    icon: Assets.saveSvg,
                  ),
                ],
              ),
              _buildBottomSheetItems(
                children: [
                  _buildIconTextTile(
                    onTap: () {
                      context.pop();
                      AppSnackbar.show(context, message: 'Comming soon!');
                    },
                    text: 'View Edit',
                    icon: Assets.editSvg,
                  ),
                  _buildIconTextTile(
                    onTap: () {
                      context.pop();
                      AppSnackbar.show(context, message: 'Comming soon!');
                    },
                    text: 'Report Post',
                    subText: "${post.postedBy.name} won't know who reported this.",
                    icon: Assets.reportSvg,
                  ),
                  _buildIconTextTile(
                    onTap: () {
                      context.pop();
                      AppSnackbar.show(context, message: 'Comming soon!');
                    },
                    text: 'Support',
                    icon: Assets.supportSvg,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  DecoratedBox _buildBottomSheetItems({required List<Widget> children}) {
    return DecoratedBox(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12.r)),
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Column(mainAxisSize: MainAxisSize.min, spacing: 12.h, children: children),
      ),
    );
  }

  InkWell _buildIconTextTile({
    required VoidCallback onTap,
    required String text,
    String? subText,
    required String icon,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          spacing: 16.w,
          children: [
            SvgPicture.asset(icon, height: 28.r, width: 28.r),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2.h,
                children: [
                  Text(text, style: AppTextStyles.switchTitle.copyWith(fontSize: 16.sp)),
                  if (subText != null)
                    FittedBox(
                      child: Text(
                        subText,
                        style: AppTextStyles.switchTitle.copyWith(fontSize: 12.sp, color: Colors.grey),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  DecoratedBox _buildAudioPlayer() {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.blue.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(width: 1, color: Colors.grey),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: FeedAudioPlayer(url: post.attachment!.first),
      ),
    );
  }
}

Widget _buildTag(String text) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(color: Colors.redAccent.shade100, borderRadius: BorderRadius.circular(20)),
    child: Text(text, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500, letterSpacing: 1.1)),
  );
}
