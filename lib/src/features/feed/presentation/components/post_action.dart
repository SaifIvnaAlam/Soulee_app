import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PostAction extends StatelessWidget {
  final String svgIcon;
  final String count;
  final Color iconColor;
  final double iconSize;
  final bool isSmall;

  const PostAction({
    super.key,
    required this.svgIcon,
    required this.count,
    this.iconColor = Colors.grey,
    this.iconSize = 20,
    this.isSmall = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey, width: 2),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal:
              count.isNotEmpty
                  ? 6
                  : isSmall
                  ? 2
                  : 6,
          vertical: isSmall ? 2 : 5,
        ),
        child: Row(
          spacing: 2,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              svgIcon,
              width: iconSize,
              height: iconSize,
              colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
              fit: BoxFit.contain,
              placeholderBuilder: (context) => SizedBox(width: iconSize, height: iconSize),
            ),
            if (count.isNotEmpty) Text(count, style: const TextStyle(fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
