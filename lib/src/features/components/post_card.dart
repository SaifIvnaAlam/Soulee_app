// import 'package:flutter/material.dart';
// import 'package:share_plus/share_plus.dart';
// import 'package:widget_mask/widget_mask.dart';

// import '../models/media_model.dart';
// import 'carousel_slider.dart';

// class PostCard extends StatefulWidget {
//   final List<MediaModel>? mediaItems;
//   final String? text;
//   final List<String>? tags;
//   final DateTime? timestamp;
//   final Map<String, dynamic>? user;

//   const PostCard({
//     super.key,
//     this.mediaItems,
//     this.text,
//     this.tags,
//     this.timestamp,
//     this.user,
//   });

//   @override
//   State<PostCard> createState() => _PostCardState();
// }

// class _PostCardState extends State<PostCard> {
//   String? selectedReaction;
//   int reactionCount = 1385;
//   bool showCommentInput = false;
//   bool showReactionBar = false;
//   final TextEditingController _commentController = TextEditingController();

//   String get timeAgo {
//     if (widget.timestamp == null) return '';
//     final difference = DateTime.now().difference(widget.timestamp!);
//     if (difference.inDays > 0) return '${difference.inDays}d';
//     if (difference.inHours > 0) return '${difference.inHours}h';
//     if (difference.inMinutes > 0) return '${difference.inMinutes}m';
//     return 'now';
//   }

//   final Map<String, String> reactions = {
//     '🌸': 'Cherry Blossom',
//     '🌺': 'Hibiscus',
//     '🌹': 'Rose',
//     '🌼': 'Blossom',
//     '🌷': 'Tulip',
//     '💐': 'Bouquet',
//   };

//   Widget buildMaskedProfileImage(Widget widget) {
//     return WidgetMask(
//       childSaveLayer: true,
//       blendMode: BlendMode.srcATop,
//       mask: widget,

//       // Image.asset(
//       //   imagePath,
//       //   fit: BoxFit.contain,
//       // ),
//       child: Image.asset(
//         'assets/images/deform_circle.png',
//         fit: BoxFit.cover,
//           height: 50,width: 50
//       ),
//     );
//   }

//   Widget _buildReactionsBar() {
//     return Positioned(
//       bottom: 45,
//       left: 30,
//       child: Material(
//         elevation: 4,
//         borderRadius: BorderRadius.circular(30),
//         child: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(30),
//           ),
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children:
//                 reactions.entries.map((entry) {
//                   return GestureDetector(
//                     onTap: () {
//                       setState(() {
//                         selectedReaction = entry.key;
//                         reactionCount++;
//                         showReactionBar = false;
//                       });
//                     },
//                     child: Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 4),
//                       child: Text(
//                         entry.key,
//                         style: const TextStyle(fontSize: 24),
//                       ),
//                     ),
//                   );
//                 }).toList(),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _reactionIconWithCount() {
//     return GestureDetector(
//       onLongPress: () => setState(() => showReactionBar = true),
//       onTap: () {
//         setState(() {
//           if (selectedReaction != null) {
//             selectedReaction = null;
//             reactionCount--;
//           } else {
//             selectedReaction = '🌸';
//             reactionCount++;
//           }
//         });
//       },
//       child: Row(
//         children: [
//           Text(selectedReaction ?? '🌸', style: const TextStyle(fontSize: 20)),
//           const SizedBox(width: 4),
//           Text('$reactionCount', style: TextStyle(color: Colors.grey.shade700)),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Card(
//           margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 0),
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
//           elevation: 0.5,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(
//                   left: 25,
//                   right: 17,
//                   top: 24,
//                   bottom: 0,
//                 ),
//                 child: ListTile(
//                   contentPadding: EdgeInsets.zero,
//                   leading: buildMaskedProfileImage(

//                     Container(
//                       decoration: BoxDecoration(
//                         // shape: BoxShape.circle,
//                         gradient: LinearGradient(
//                           begin: Alignment.topLeft,
//                           end: Alignment.bottomRight,
//                           colors: [
//                             Colors.purple.shade300,
//                             Colors.pink.shade300,
//                             Colors.orange.shade300,
//                           ],
//                         ),
//                       ),
//                       child: Image.asset('assets/images/cat.png',fit: BoxFit.contain,)

//                       // const CircleAvatar(
//                       //   backgroundImage: AssetImage('assets/images/user.jpg'),
//                       // ),
//                     ),

//                   ),

//                   title: SingleChildScrollView(
//                     scrollDirection: Axis.horizontal,
//                     child: Row(
//                       children: [
//                         Text(
//                           widget.user?['name'] ?? '',
//                           style: const TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         const SizedBox(width: 2),
//                         Text(
//                           widget.user?['username'] ?? '',
//                           style: TextStyle(color: Colors.grey[600], fontSize: 14),
//                         ),
//                       ],
//                     ),
//                   ),
//                   subtitle: Text(
//                     timeAgo,
//                     style: TextStyle(color: Colors.grey[500], fontSize: 12),
//                   ),
//                   trailing: const Icon(Icons.more_vert),
//                 ),
//               ),
//               const SizedBox(height: 0),
//               if (widget.text != null)
//                 Padding(
//                   padding: const EdgeInsets.only(left: 25, right: 17),
//                   child: Text(
//                     widget.text!,
//                     style: const TextStyle(fontSize: 14),
//                   ),
//                 ),
//               const SizedBox(height: 8),

//               if (widget.tags != null && widget.tags!.isNotEmpty)
//                 Padding(
//                   padding: const EdgeInsets.only(left: 25, right: 17),
//                   child: Wrap(
//                     spacing: 6,
//                     children:
//                         widget.tags!
//                             .map(
//                               (tag) => Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 12,
//                                   vertical: 4,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: const Color(0xFFFF6B6B),
//                                   borderRadius: BorderRadius.circular(20),
//                                 ),
//                                 child: Text(
//                                   tag,
//                                   style: const TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 12,
//                                   ),
//                                 ),
//                               ),
//                             )
//                             .toList(),
//                   ),
//                 ),
//               const SizedBox(height: 10),
//               if (widget.mediaItems != null && widget.mediaItems!.isNotEmpty)
//                 CarouselSlider(mediaItems: widget.mediaItems!),
//               const SizedBox(height: 10),
//               Padding(
//                 padding: const EdgeInsets.only(
//                   left: 25,
//                   right: 17,
//                   top: 10,
//                   bottom: 10,
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     _reactionIconWithCount(),
//                     _iconWithText(
//                       iconAssetPath: 'assets/icons/bottom_comment.png',
//                       text: '58',
//                       isCommentButton: true,
//                     ),
//                     _iconWithText(
//                       iconAssetPath: 'assets/icons/empty_like.png',
//                       text: '9',
//                     ),

//                     _iconWithText(
//                       iconAssetPath: 'assets/icons/bottom_share.png',
//                       text: '23',
//                       onTap: () {
//                         Share.share('''
//                           Check out this beautiful post on Soulee! 🌸

//                           "The riverine country of Bangladesh is one of the most densely populated countries in the world."

//                           #Nature #Beautiful #Forest
//                           ''', subject: 'Soulee Post');
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//               if (showCommentInput)
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8.0),
//                   child: Row(
//                     children: [
//                       Expanded(
//                         child: TextField(
//                           controller: _commentController,
//                           decoration: InputDecoration(
//                             hintText: 'Write a comment...',
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(20),
//                               borderSide: BorderSide(
//                                 color: Colors.grey.shade300,
//                               ),
//                             ),
//                             contentPadding: const EdgeInsets.symmetric(
//                               horizontal: 16,
//                               vertical: 8,
//                             ),
//                           ),
//                         ),
//                       ),
//                       IconButton(
//                         icon: const Icon(Icons.send),
//                         onPressed: () {
//                           if (_commentController.text.isNotEmpty) {
//                             _commentController.clear();
//                             setState(() => showCommentInput = false);
//                           }
//                         },
//                       ),
//                     ],
//                   ),
//                 ),
//             ],
//           ),
//         ),
//         if (showReactionBar) _buildReactionsBar(),
//       ],
//     );
//   }

//   Widget _iconWithText({
//     IconData? icon,
//     String? iconAssetPath,
//     String? text,
//     bool isCommentButton = false,
//     VoidCallback? onTap,
//   }) {
//     return Flexible(
//       child: GestureDetector(
//         onTap:
//             isCommentButton
//                 ? () => setState(() => showCommentInput = !showCommentInput)
//                 : onTap,
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             if (iconAssetPath != null)
//               Image.asset(
//                 iconAssetPath,
//                 width: 24,
//                 height: 24,
//                 fit: BoxFit.contain,
//               )
//             else if (icon != null)
//               Icon(icon, color: Colors.grey.shade700, size: 24),
//             const SizedBox(width: 2),
//             Flexible(
//               child: Text(
//                 text ?? '',
//                 style: TextStyle(color: Colors.grey.shade700),
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class MyCustomShapeClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     // Define your custom path here (replace this example with your shape)
//     Path path = Path();

//     // Example custom path (replace with your actual custom shape)
//     path.moveTo(size.width * 0.5, 0); // Top center
//     path.lineTo(size.width, size.height * 0.5); // Middle right
//     path.lineTo(size.width * 0.5, size.height); // Bottom center
//     path.lineTo(0, size.height * 0.5); // Middle left
//     path.close(); // Close the path (connect last point to first)

//     return path;  // Return the path that defines your custom shape
//   }

//   @override
//   bool shouldReclip(CustomClipper<Path> oldClipper) {
//     return false;  // No need to reclip unless your shape changes dynamically
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:soulee/src/features/components/carousel_slider.dart';



// class PostCard extends StatelessWidget {
//   const PostCard({super.key});

//   // final Post post;
//   final bool isLiked = true;
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               CircleAvatar(backgroundImage: CachedNetworkImageProvider("asdas"), radius: 28),
//               const SizedBox(width: 10),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("", style: TextStyle(fontWeight: FontWeight.bold)),
//                   Row(
//                     children: [
//                       Icon(Icons.group),
//                       SizedBox(width: 12),
//                       Text(
//                         "time", style: const TextStyle(color: Colors.grey, fontSize: 12)),
//                     ],
//                   ),
//                 ],
//               ),
//               const Spacer(),
//               const Icon(Icons.more_vert),
//             ],
//           ),
//           const SizedBox(height: 12),
//           // Caption
//           // post.description != null && post.description!.trim().isNotEmpty
//           //     ? Padding(
//           //       padding: const EdgeInsets.all(8.0),
//           //       child: Text("asdasdasd"!, style: const TextStyle(fontSize: 14)),
//           //     )
//           //     : const SizedBox.shrink(),
//           // Tags
//           // Wrap(spacing: 8, children: [for (var tag in post.tags) _buildTag(tag)]),
//           const SizedBox(height: 12),
//           SizedBox(
//             height: 200,
//             child: PageView.builder(
//               // itemCount: post.imageUrls?.length ?? 0,
//               itemBuilder: (context, index) {
//                 CarouselSlider(mediaItems: []);
//                 // final image = post.imageUrls![index];
//                 // return ClipRRect(
//                 //   borderRadius: BorderRadius.circular(12),
//                 //   child: CachedNetworkImage(
//                 //     "",
//                 //     imageUrl: "",
//                 //     width: double.infinity,
//                 //     fit: BoxFit.cover,
//                 //     placeholder: (context, url) => Center(child: CircularProgressIndicator()),
//                 //     errorWidget: (context, url, error) => Icon(Icons.broken_image),
//                 //   ),
//                 // );

//                 return null;
//               },
//             ),
//           ),
//           const SizedBox(height: 12),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Row(
//                 children: [
//                   GestureDetector(
//                     onTap: () {},
//                     child: _PostAction(icon: Icons.favorite, count: "1", iconColor: Colors.pinkAccent,
//                     ),
//                   ),
                 
//                   SizedBox(width: 10),
//                   _PostAction(icon: Icons.comment, count: 12.toString()),
//                 ],
//               ),
//               Row(
//                 children: [
//                   _PostAction(icon: Icons.bookmark, count: ''),
//                   SizedBox(width: 10),
//                   _PostAction(icon: Icons.share, count: '21'),
//                 ],
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   static Widget _buildTag(String text) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//       decoration: BoxDecoration(color: Colors.redAccent.shade100, borderRadius: BorderRadius.circular(20)),
//       child: Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
//     );
//   }
// }

// class _PostAction extends StatelessWidget {
//   final IconData icon;
//   final String count;
//   final Color iconColor;

//   const _PostAction({required this.icon, required this.count, this.iconColor = Colors.grey});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey)),
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: count.isNotEmpty ? 20 : 10, vertical: 5),
//         child: Row(
//           children: [
//             Icon(icon, size: 20, color: iconColor),
//             const SizedBox(width: 6),
//             if (count.isNotEmpty) Text(count, style: const TextStyle(fontWeight: FontWeight.w500)),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  const PostCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CircleAvatar(),
                    Column(
                      children: [
                        Text("User name"),
                        Row(children: [Icon(Icons.group), Text("time")]),
                      ],
                    ),
                 
                  ],
                ),
                Icon(Icons.more_vert),
              ],
            ),
            Text("Description"),
            _buildTag("asasa"),
            SizedBox(height: 20),
            Container(height: 200, width: double.infinity, color: Colors.amber),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _PostAction(icon: Icons.abc, count: "1"),
                _PostAction(icon: Icons.comment, count: "1"),
                
                Row(
                  children: [_PostAction(icon: Icons.favorite, count: "1"), _PostAction(icon: Icons.share, count: "1")],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildTag(String text) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(color: Colors.redAccent.shade100, borderRadius: BorderRadius.circular(20)),
    child: Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
  );
}

class _PostAction extends StatelessWidget {
  final IconData icon;
  final String count;
  final Color iconColor;

  const _PostAction({required this.icon, required this.count, this.iconColor = Colors.grey});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: count.isNotEmpty ? 20 : 10, vertical: 5),
        child: Row(
          children: [
            Icon(icon, size: 20, color: iconColor),
            const SizedBox(width: 6),
            if (count.isNotEmpty) Text(count, style: const TextStyle(fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
