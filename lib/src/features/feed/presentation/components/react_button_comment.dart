import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/features/feed/application/like_comment_cubit/like_comment_cubit.dart';
import 'package:soulee/src/features/feed/domain/models/comment.dart';
import 'package:soulee/src/features/feed/domain/models/reaction.dart';

class ReactButtonComment extends StatefulWidget {
  final Reaction? currentReaction;
  final Comment comment;
  final String postId;

  const ReactButtonComment({
    super.key,
    this.currentReaction,
    required this.comment,
    required this.postId,
  });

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
            GestureDetector(
              onTap: _removeOverlay,
              child: Container(color: Colors.transparent),
            ),
            Positioned(
              top: offset.dy - 60,
              left: offset.dx,
              child: Material(
                color: Colors.transparent,
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(blurRadius: 10, color: Colors.black26),
                    ],
                  ),
                  child: Row(
                    spacing: 12,
                    mainAxisSize: MainAxisSize.min,
                    children:
                        _reactions.map((reaction) {
                          return GestureDetector(
                            onTap: () {
                              //TODO

                              blocContext.read<LikeCommentCubit>().reactComment(
                                widget.postId,
                                widget.comment.id,
                                reaction.id,
                              );
                              _removeOverlay();
                            },
                            child: Image.asset(reaction.icon),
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
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (_) => LikeCommentCubit(
            initialCount:
                int.tryParse(widget.comment.reactionCount.toString()) ?? 0,
            initialReaction: widget.currentReaction?.id,
          ),
      child: BlocBuilder<LikeCommentCubit, LikeCommentState>(
        builder: (context, state) {
          final count = state.count;
          final reaction = state.reaction;

          return GestureDetector(
            onTap: () {
              if (widget.currentReaction == null) {
                context.read<LikeCommentCubit>().reactComment(
                  widget.postId,
                  widget.comment.id,
                  reactions[0].id,
                );
              } else {
                context.read<LikeCommentCubit>().reactComment(
                  widget.postId,
                  widget.comment.id,
                  null,
                );
              }
            },
            onLongPress: () => _showReactions(context),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey, width: 2),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: Row(
                  spacing: 4,
                  children: [
                    reaction == null
                        ? Icon(
                          Icons.emoji_emotions_outlined,
                          color: Colors.grey[700],
                        )
                        : Image.asset(
                          reactions.firstWhere((r) => r.id == reaction).icon,
                        ),
                    Text(
                      count.toString(),
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
