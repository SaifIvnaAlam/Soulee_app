import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/feed/application/like_comment_cubit/like_comment_cubit.dart';
import 'package:soulee/src/features/feed/domain/models/comment.dart';
import 'package:soulee/src/features/feed/domain/models/reaction.dart';

class ReactButtonComment extends StatefulWidget {
  final Reaction? currentReaction;
  final Comment comment;
  final String postId;

  const ReactButtonComment({super.key, this.currentReaction, required this.comment, required this.postId});

  @override
  State<ReactButtonComment> createState() => _ReactButtonCommentState();
}

class _ReactButtonCommentState extends State<ReactButtonComment> {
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
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: EdgeInsets.only(top: offset.dy - 70),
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
                            return TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0.0, end: 1.0),
                              duration: Duration(milliseconds: 300),
                              curve: Curves.elasticOut,
                              builder: (context, scale, child) {
                                return Transform.scale(scale: scale, child: child);
                              },
                              child: GestureDetector(
                                onTap: () {
                                  blocContext.read<LikeCommentCubit>().reactComment(
                                    widget.postId,
                                    widget.comment.id,
                                    reaction.id,
                                  );
                                  _removeOverlay();
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 6),
                                  child: CircleAvatar(
                                    radius: 20,
                                    backgroundColor: AppColors.primaryColor.withAlpha(50),
                                    child: Image.asset(reaction.icon),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                    ),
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
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LikeCommentCubit, LikeCommentState>(
      builder: (context, state) {
        // final count = state.count;
        // final reaction = state.reaction;

        final reactionId = state.reaction;
        final isLiked = reactionId != null;

        final reaction = reactions.firstWhere(
          (r) => r.id == reactionId,
          orElse: () => Reaction(id: '', name: '', icon: ''),
        );

        return GestureDetector(
          onTap: () {
            context.read<LikeCommentCubit>().reactComment(
              widget.postId,
              widget.comment.id,
              isLiked ? null : reactions[0].id,
            );
          },
          onLongPress: () => _showReactions(context),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            child: Row(
              spacing: 4,
              children: [
                isLiked
                    ? Image.asset(reaction.icon, height: 18, width: 18)
                    : Text("Like", style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.normal)),
              ],
            ),
          ),
        );
      },
    );
  }
}
