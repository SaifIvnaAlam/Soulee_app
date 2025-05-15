import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:soulee/src/features/components/trianguler_clipper.dart';
import 'package:widget_mask/widget_mask.dart';

import '../models/media_model.dart';
import 'carousel_slider.dart';

class PostCard extends StatefulWidget {
  final List<MediaModel>? mediaItems;
  final String? text;
  final List<String>? tags;
  final DateTime? timestamp;
  final Map<String, dynamic>? user;

  const PostCard({
    super.key,
    this.mediaItems,
    this.text,
    this.tags,
    this.timestamp,
    this.user,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  String? selectedReaction;
  int reactionCount = 1385;
  bool showCommentInput = false;
  bool showReactionBar = false;
  final TextEditingController _commentController = TextEditingController();

  String get timeAgo {
    if (widget.timestamp == null) return '';
    final difference = DateTime.now().difference(widget.timestamp!);
    if (difference.inDays > 0) return '${difference.inDays}d';
    if (difference.inHours > 0) return '${difference.inHours}h';
    if (difference.inMinutes > 0) return '${difference.inMinutes}m';
    return 'now';
  }

  final Map<String, String> reactions = {
    '🌸': 'Cherry Blossom',
    '🌺': 'Hibiscus',
    '🌹': 'Rose',
    '🌼': 'Blossom',
    '🌷': 'Tulip',
    '💐': 'Bouquet',
  };



  Widget buildMaskedProfileImage(Widget widget) {
    return WidgetMask(
      childSaveLayer: true,
      blendMode: BlendMode.srcATop,
      mask: widget,

      // Image.asset(
      //   imagePath,
      //   fit: BoxFit.contain,
      // ),
      child: Image.asset(
        'assets/images/deform_circle.png',
        fit: BoxFit.cover,
          height: 50,width: 50
      ),
    );
  }

  Widget _buildReactionsBar() {
    return Positioned(
      bottom: 45,
      left: 30,
      child: Material(
        elevation: 4,
        borderRadius: BorderRadius.circular(30),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children:
                reactions.entries.map((entry) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedReaction = entry.key;
                        reactionCount++;
                        showReactionBar = false;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Text(
                        entry.key,
                        style: const TextStyle(fontSize: 24),
                      ),
                    ),
                  );
                }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _reactionIconWithCount() {
    return GestureDetector(
      onLongPress: () => setState(() => showReactionBar = true),
      onTap: () {
        setState(() {
          if (selectedReaction != null) {
            selectedReaction = null;
            reactionCount--;
          } else {
            selectedReaction = '🌸';
            reactionCount++;
          }
        });
      },
      child: Row(
        children: [
          Text(selectedReaction ?? '🌸', style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 4),
          Text('$reactionCount', style: TextStyle(color: Colors.grey.shade700)),
        ],
      ),
    );
  }




  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Card(
          margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 0),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          elevation: 0.5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  left: 25,
                  right: 17,
                  top: 24,
                  bottom: 0,
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: buildMaskedProfileImage(

                    Container(
                      decoration: BoxDecoration(
                        // shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.purple.shade300,
                            Colors.pink.shade300,
                            Colors.orange.shade300,
                          ],
                        ),
                      ),
                      child: Image.asset('assets/images/cat.png',fit: BoxFit.contain,)


                      // const CircleAvatar(
                      //   backgroundImage: AssetImage('assets/images/user.jpg'),
                      // ),
                    ),


                  ),




                  title: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Text(
                          widget.user?['name'] ?? '',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(width: 2),
                        Text(
                          widget.user?['username'] ?? '',
                          style: TextStyle(color: Colors.grey[600], fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  subtitle: Text(
                    timeAgo,
                    style: TextStyle(color: Colors.grey[500], fontSize: 12),
                  ),
                  trailing: const Icon(Icons.more_vert),
                ),
              ),
              const SizedBox(height: 0),
              if (widget.text != null)
                Padding(
                  padding: const EdgeInsets.only(left: 25, right: 17),
                  child: Text(
                    widget.text!,
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
              const SizedBox(height: 8),

              if (widget.tags != null && widget.tags!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(left: 25, right: 17),
                  child: Wrap(
                    spacing: 6,
                    children:
                        widget.tags!
                            .map(
                              (tag) => Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFF6B6B),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  tag,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                  ),
                ),
              const SizedBox(height: 10),
              if (widget.mediaItems != null && widget.mediaItems!.isNotEmpty)
                CarouselSlider(mediaItems: widget.mediaItems!),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(
                  left: 25,
                  right: 17,
                  top: 10,
                  bottom: 10,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _reactionIconWithCount(),
                    _iconWithText(
                      iconAssetPath: 'assets/icons/bottom_comment.png',
                      text: '58',
                      isCommentButton: true,
                    ),
                    _iconWithText(
                      iconAssetPath: 'assets/icons/empty_like.png',
                      text: '9',
                    ),

                    _iconWithText(
                      iconAssetPath: 'assets/icons/bottom_share.png',
                      text: '23',
                      onTap: () {
                        Share.share('''
                          Check out this beautiful post on Soulee! 🌸
                          
                          "The riverine country of Bangladesh is one of the most densely populated countries in the world."
                          
                          #Nature #Beautiful #Forest
                          ''', subject: 'Soulee Post');
                      },
                    ),
                  ],
                ),
              ),
              if (showCommentInput)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _commentController,
                          decoration: InputDecoration(
                            hintText: 'Write a comment...',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide(
                                color: Colors.grey.shade300,
                              ),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.send),
                        onPressed: () {
                          if (_commentController.text.isNotEmpty) {
                            _commentController.clear();
                            setState(() => showCommentInput = false);
                          }
                        },
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        if (showReactionBar) _buildReactionsBar(),
      ],
    );
  }

  Widget _iconWithText({
    IconData? icon,
    String? iconAssetPath,
    String? text,
    bool isCommentButton = false,
    VoidCallback? onTap,
  }) {
    return Flexible(
      child: GestureDetector(
        onTap:
            isCommentButton
                ? () => setState(() => showCommentInput = !showCommentInput)
                : onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (iconAssetPath != null)
              Image.asset(
                iconAssetPath,
                width: 24,
                height: 24,
                fit: BoxFit.contain,
              )
            else if (icon != null)
              Icon(icon, color: Colors.grey.shade700, size: 24),
            const SizedBox(width: 2),
            Flexible(
              child: Text(
                text ?? '',
                style: TextStyle(color: Colors.grey.shade700),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class MyCustomShapeClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    // Define your custom path here (replace this example with your shape)
    Path path = Path();

    // Example custom path (replace with your actual custom shape)
    path.moveTo(size.width * 0.5, 0); // Top center
    path.lineTo(size.width, size.height * 0.5); // Middle right
    path.lineTo(size.width * 0.5, size.height); // Bottom center
    path.lineTo(0, size.height * 0.5); // Middle left
    path.close(); // Close the path (connect last point to first)

    return path;  // Return the path that defines your custom shape
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;  // No need to reclip unless your shape changes dynamically
  }
}