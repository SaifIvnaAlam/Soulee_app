import 'dart:developer';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/auth/presentation/components/app_app_bar.dart';
import 'package:soulee/src/features/feed/application/fetch_post_comments/fetch_post_comments_cubit.dart';
import 'package:soulee/src/features/feed/domain/models/comment.dart';
import 'package:soulee/src/features/feed/infrastructure/feed_repository.dart';
import 'package:soulee/src/features/feed/presentation/components/app_carousel_slider.dart';
import 'package:soulee/src/features/feed/presentation/components/comment_tile.dart';
import 'package:soulee/src/features/feed/presentation/components/post_actions.dart';
import 'package:soulee/src/features/feed/presentation/components/posted_by_info.dart';
import 'package:soulee/src/features/feed/presentation/components/video_player.dart';

class PostDetailsPage extends StatefulWidget {
  const PostDetailsPage({super.key, required this.post, this.isVideo = false});
  static const String route = 'post_details_page';
  final Post post;
  final bool isVideo;

  @override
  State<PostDetailsPage> createState() => _PostDetailsPageState();
}

class _PostDetailsPageState extends State<PostDetailsPage> {
  TextEditingController commentController = TextEditingController();
  String? replyToCommentId;
  final commentFocusNode = FocusNode();
  bool isSubmitting = false;

  @override
  void initState() {
    _getPostComments();
    super.initState();
  }

  _getPostComments() {
    context.read<FetchPostCommentsCubit>().fetchComments(widget.post.id);
  }

  @override
  Widget build(BuildContext context) {
    // if (widget.post.currentUserReaction != null) {
    //   myReaction = widget.post.currentUserReaction;
    // }
    // int commentCount = int.tryParse(widget.post.commentCount.toString()) ?? 0;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, _) {
        if (replyToCommentId != null) {
          replyToCommentId = null;
          commentFocusNode.unfocus();
        } else {
          context.pop();
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppAppBar(title: 'POST'),
        body: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 70),
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                children: [
                  PostedByInfo(post: widget.post),
                  const SizedBox(height: 10),

                  /// Post Content
                  Text(widget.post.caption ?? '', style: TextStyle(fontSize: 16.sp, height: 1.5)),
                  const SizedBox(height: 16),

                  /// Post Media
                  if (widget.post.attachment?.isNotEmpty == true)
                    (widget.post.attachment != null && widget.post.attachment!.isNotEmpty)
                        ? (widget.post.isVideo == true)
                            ? VideoPlayerWidget(videoUrl: widget.post.attachment!.first)
                            : AppCarouselSlider(items: widget.post.attachment!)
                        : const SizedBox.shrink(),
                  const SizedBox(height: 8),

                  /// Reactions Row
                  PostActions(postId: widget.post.id),
                  Divider(height: 20),

                  /// Comment Section Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("COMMENTS", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp)),
                      Row(
                        children: [
                          Text("Recent", style: TextStyle(color: Colors.black87)),
                          Icon(Icons.expand_more_rounded),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  /// Comment List
                  BlocBuilder<FetchPostCommentsCubit, FetchPostCommentsState>(
                    builder: (context, state) {
                      return state.map(
                        initial: (_) => const SizedBox.shrink(),
                        loading: (_) => const Center(child: CircularProgressIndicator()),
                        loaded: (data) {
                          if (data.comments.isEmpty) {
                            return const Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Text("No comments yet. Be the first to comment!"),
                            );
                          }
                          // final allComments = data.comments;
                          // final baseComments = data.comments.where((d) => d.parentId == null).toList();

                          final commentsByParentId = <String?, List<Comment>>{};
                          for (final comment in data.comments) {
                            commentsByParentId.putIfAbsent(comment.parentId, () => []).add(comment);
                          }
                          final baseComments = commentsByParentId[null] ?? [];

                          return ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: baseComments.length,
                            separatorBuilder: (_, __) => const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final comment = baseComments[index];
                              return CommentTile(
                                comment: comment,
                                postId: widget.post.id,
                                replyToCommentId: replyToCommentId,
                                commentsByParentId: commentsByParentId,
                                onReplyTap: (String commentId) {
                                  setState(() {
                                    replyToCommentId = commentId;
                                  });
                                  FocusScope.of(context).requestFocus(commentFocusNode);
                                  log('Replying to ($replyToCommentId)');
                                },
                              );
                            },
                          );
                        },
                        error: (_) => const Center(child: Text("Failed to load comments")),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),

            /// Fixed Comment Input
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.gray200,
                    border: Border.all(color: AppColors.gray),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: TextField(
                    focusNode: commentFocusNode,
                    controller: commentController,
                    decoration: InputDecoration(
                      hintText: 'Type your comment here...',
                      border: InputBorder.none,
                      suffix:
                          isSubmitting
                              ? Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                ),
                              )
                              : Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // IconButton(
                                  //   icon: Icon(Icons.add, size: 20),
                                  //   padding: EdgeInsets.zero,
                                  //   constraints: BoxConstraints(),
                                  //   onPressed: () {},
                                  // ),
                                  // SizedBox(width: 4),
                                  // IconButton(
                                  //   icon: Icon(Icons.emoji_emotions_outlined, size: 20),
                                  //   padding: EdgeInsets.zero,
                                  //   constraints: BoxConstraints(),
                                  //   onPressed: () {},
                                  // ),
                                  // SizedBox(width: 4),
                                  // IconButton(
                                  //   icon: Icon(Icons.gif_box_outlined, size: 20),
                                  //   padding: EdgeInsets.zero,
                                  //   constraints: BoxConstraints(),
                                  //   onPressed: () {},
                                  // ),
                                  SizedBox(width: 4),
                                  GestureDetector(
                                    onTap: () {
                                      final comment = commentController.text.trim();
                                      if (comment.isEmpty || isSubmitting) return;

                                      setState(() {
                                        isSubmitting = true;
                                      });

                                      FeedRepository()
                                          .addCommentToPost(
                                            postId: widget.post.id,
                                            commentText: comment,
                                            parentCommentId: replyToCommentId,
                                            notificationReceiverId: widget.post.postedBy.id,
                                          )
                                          .then((success) {
                                            if (success) {
                                              commentController.clear();
                                              replyToCommentId = null;
                                              context.read<FetchPostCommentsCubit>().fetchComments(widget.post.id);
                                            }
                                          })
                                          .whenComplete(() {
                                            setState(() {
                                              isSubmitting = false;
                                            });
                                          });
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(color: AppColors.primaryColor, shape: BoxShape.circle),
                                      child: Icon(Icons.send, color: Colors.white, size: 16),
                                    ),
                                  ),
                                ],
                              ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
