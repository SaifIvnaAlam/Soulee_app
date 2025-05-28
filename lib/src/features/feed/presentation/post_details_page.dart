import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:soulee/src/core/helpers/helpers.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/feed/application/fetch_post_comments/fetch_post_comments_cubit.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';
import 'package:soulee/src/features/feed/domain/models/reaction.dart';
import 'package:soulee/src/features/feed/infrastructure/feed_repository.dart';
import 'package:soulee/src/features/feed/presentation/components/post_action.dart';
import 'package:soulee/src/features/feed/presentation/components/react_button.dart';

class PostDetailsPage extends StatefulWidget {
  PostDetailsPage({super.key, required this.post});
  static const String route = 'post_details_page';
  Post post;

  @override
  State<PostDetailsPage> createState() => _PostDetailsPageState();
}

class _PostDetailsPageState extends State<PostDetailsPage> {
  TextEditingController commentController = TextEditingController();
  Reaction? myReaction;

  @override
  Widget build(BuildContext context) {
    if (widget.post.currentUserReaction != null) {
      myReaction = widget.post.currentUserReaction;
    }
    int commentCount = int.tryParse(widget.post.commentCount.toString()) ?? 0;
    context.read<FetchPostCommentsCubit>().fetchComments(widget.post.id);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'POST',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 70),
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              children: [
                /// Post Author
                Row(
                  children: [
                    CircleAvatar(
                      backgroundImage: NetworkImage(
                        widget.post.postedBy.imageUrl,
                      ),
                      radius: 25,
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.post.postedBy.name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          Helpers.getTimeAgo(widget.post.postedAt),
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                /// Post Content
                Text(
                  widget.post.caption ?? '',
                  style: const TextStyle(fontSize: 16, height: 1.5),
                ),
                const SizedBox(height: 16),

                /// Post Media
                if (widget.post.attachment?.isNotEmpty == true)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      widget.post.attachment!.first,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                const SizedBox(height: 12),

                /// Reactions Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ReactButton(
                      post: widget.post,
                      currentReaction: myReaction,
                      onReact: (reaction) {
                        setState(() {
                          setState(() => myReaction = reaction);
                        });
                      },
                    ),
                    PostAction(
                      svgIcon: Assets.commentIconSvg,
                      count: commentCount.toString(),
                    ),
                    PostAction(svgIcon: Assets.shareIconSvg, count: '21'),
                  ],
                ),
                const SizedBox(height: 20),

                /// Comment Section Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "COMMENTS",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Row(
                      children: [
                        Text("Recent", style: TextStyle(color: Colors.grey)),
                        Icon(Icons.arrow_drop_down),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                /// Comment List
                BlocBuilder<FetchPostCommentsCubit, FetchPostCommentsState>(
                  builder: (context, state) {
                    return state.map(
                      initial: (_) => const SizedBox.shrink(),
                      loading:
                          (_) =>
                              const Center(child: CircularProgressIndicator()),
                      loaded: (data) {
                        if (data.comments.isEmpty) {
                          return const Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Text(
                              "No comments yet. Be the first to comment!",
                            ),
                          );
                        }
                        return ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: data.comments.length,
                          separatorBuilder:
                              (_, __) => const Divider(height: 25),
                          itemBuilder: (context, index) {
                            final comment = data.comments[index];
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CircleAvatar(
                                  backgroundImage: NetworkImage(
                                    comment.userProfileUrl ?? "",
                                  ),
                                  radius: 18,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        comment.userName,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Text(comment.text),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Text(
                                            "2m",
                                            style: TextStyle(
                                              color: Colors.grey[600],
                                              fontSize: 12,
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          const Icon(
                                            Icons.favorite,
                                            size: 14,
                                            color: Colors.red,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            "24",
                                            style: TextStyle(
                                              color: Colors.grey[600],
                                              fontSize: 12,
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          const Icon(
                                            Icons.reply,
                                            size: 14,
                                            color: Colors.blue,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            "2",
                                            style: TextStyle(
                                              color: Colors.grey[600],
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  Icons.more_vert,
                                  size: 18,
                                  color: Colors.grey[600],
                                ),
                              ],
                            );
                          },
                        );
                      },
                      error:
                          (_) => const Center(
                            child: Text("Failed to load comments"),
                          ),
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
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: TextField(
                        controller: commentController,
                        decoration: const InputDecoration(
                          hintText: 'Type your comment here...',
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: () {
                      final comment = commentController.text.trim();
                      if (comment.isEmpty) return;

                      FeedRepository()
                          .addCommentToPost(
                            postId: widget.post.id,
                            commentText: comment,
                          )
                          .then((success) {
                            if (success) {
                              commentController.clear();
                              context
                                  .read<FetchPostCommentsCubit>()
                                  .fetchComments(widget.post.id);
                            }
                          });
                    },
                    child: Container(
                      height: 45,
                      width: 45,
                      decoration: BoxDecoration(
                        color: Colors.redAccent,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.send,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
