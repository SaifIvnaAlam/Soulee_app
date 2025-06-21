import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:soulee/src/core/helpers/helpers.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/features/feed/presentation/components/app_image_viewer.dart';

class PostedByInfo extends StatelessWidget {
  const PostedByInfo({super.key, required this.post, this.size = 44});

  final Post post;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 15,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: AppImageViewer(
            post.postedBy.imageUrl,
            height: size,
            width: size,
            placeholderWidget: Image.asset('assets/icons/boy_placeholder.png'),
            errorWidget: Image.asset('assets/icons/boy_placeholder.png'),
          ),
        ),
        // ? CircleAvatar(backgroundImage: CachedNetworkImageProvider(post.postedBy.imageUrl), minRadius: 30)
        // : CircleAvatar(minRadius: 30, child: Icon(Icons.person, size: 30)),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 5,
          children: [
            Text(post.postedBy.name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            Row(
              spacing: 4,
              children: [
                SvgPicture.asset('assets/icons/clock.svg'),
                Text(Helpers.getTimeAgo(post.postedAt)),
                SizedBox(width: 4),
                //TODO post audience dynamic
                Icon(Icons.public, color: Colors.black54, size: 18),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
