import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PostAction extends StatelessWidget {
  final String svgIcon;
  final String count;
  final Color iconColor;
  final double iconSize;

  const PostAction({
    super.key,
    required this.svgIcon,
    required this.count,
    this.iconColor = Colors.grey,
    this.iconSize = 20,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey, width: 2),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: count.isNotEmpty ? 20 : 10, vertical: 5),
        child: Row(
          children: [
            SvgPicture.asset(
              svgIcon,
              width: iconSize,
              height: iconSize,
              colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
              fit: BoxFit.contain,
              placeholderBuilder: (context) => SizedBox(width: iconSize, height: iconSize),
            ),
            const SizedBox(width: 6),
            if (count.isNotEmpty) Text(count, style: const TextStyle(fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
