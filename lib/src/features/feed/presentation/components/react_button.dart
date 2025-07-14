import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/feed/application/like_cubit/like_cubit.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';
import 'package:soulee/src/features/feed/domain/models/reaction.dart';
import 'package:soulee/src/features/feed/application/posts_cubit.dart';

class ReactButton extends StatefulWidget {
  final Post post;

  const ReactButton({super.key, required this.post});

  @override
  State<ReactButton> createState() => _ReactButtonState();
}

class _ReactButtonState extends State<ReactButton> {
  void _handleReaction(BuildContext context, String? newReactionId) async {
    int count = await context.read<LikeCubit>().reactPost(
      postId: widget.post.id,
      reactId: newReactionId,
      notificationRecieverId: widget.post.postedBy.id,
    );

    final matchedReaction = newReactionId != null ? reactions.firstWhere((r) => r.id == newReactionId) : null;
    final updatedPost = widget.post.copyWith(currentUserReaction: matchedReaction, reactionCount: count);

    context.read<PostsCubit>().updatePost(updatedPost);
  }

  OverlayEntry? _overlayEntry;

  List<Reaction> get _reactions => reactions;

  void _showReactions(BuildContext blocContext) {
    final renderBox = context.findRenderObject() as RenderBox;
    final offset = renderBox.localToGlobal(Offset.zero);

    _overlayEntry = OverlayEntry(
      builder: (_) {
        return Stack(
          children: [
            GestureDetector(onTap: _removeOverlay, child: Container(color: Colors.transparent)),
            Positioned(
              top: offset.dy - 60,
              left: offset.dx + MediaQuery.sizeOf(context).width * .125,
              child: Material(
                color: Colors.transparent,
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black26)],
                  ),
                  child: Row(
                    spacing: 12,
                    mainAxisSize: MainAxisSize.min,
                    children:
                        _reactions.map((reaction) {
                          return GestureDetector(
                            onTap: () {
                              HapticFeedback.lightImpact();
                              _handleReaction(blocContext, reaction.id);
                              _removeOverlay();
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.primaryColor, width: 2),
                              ),
                              child: CircleAvatar(
                                radius: 20,
                                backgroundColor: AppColors.primaryColor.withAlpha(50),
                                child: Image.asset(reaction.icon),
                              ),
                            ),
                          );
                        }).toList(),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeOverlay() {
    HapticFeedback.lightImpact();
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (_) => LikeCubit(
            initialCount: int.tryParse(widget.post.reactionCount.toString()) ?? 0,
            initialReaction: widget.post.currentUserReaction?.id,
          ),
      child: BlocBuilder<LikeCubit, LikeState>(
        builder: (context, state) {
          final count = state.count;
          final reaction = state.reaction;

          //listen to postsCubit update
          return BlocListener<PostsCubit, Map<String, Post>>(
            listenWhen: (previous, current) {
              final prevPost = previous[widget.post.id];
              final currentPost = current[widget.post.id];

              if (prevPost == null || currentPost == null) return false;

              return prevPost.reactionCount != currentPost.reactionCount ||
                  prevPost.currentUserReaction != currentPost.currentUserReaction;
            },
            listener: (context, postsState) {
              final updatedPost = postsState[widget.post.id];
              if (updatedPost != null) {
                context.read<LikeCubit>().updateFromExternal(
                  updatedPost.reactionCount ?? 0,
                  updatedPost.currentUserReaction?.id ?? null,
                );
              }
            },
            child: GestureDetector(
              onTap: () {
                if (widget.post.currentUserReaction == null) {
                  _handleReaction(context, reactions[0].id);
                } else {
                  _handleReaction(context, null);
                }
              },
              onLongPress: () => _showReactions(context),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(32.r),
                  border: Border.all(color: Color(0xFFBFBFBF), width: 1),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 4.w,
                    children: [
                      reaction == null
                          ? Image.asset(Assets.noReactionIconPng)
                          : Image.asset(reactions.firstWhere((r) => r.id == reaction).icon),
                      if (count != 0)
                        Expanded(
                          child: Text(
                            count.toString(),
                            style: AppTextStyles.appBarTitle.copyWith(fontSize: 12.sp, fontWeight: FontWeight.w400),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
