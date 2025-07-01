import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class InfoIconText extends StatelessWidget {
  final String iconPath;
  final String label;

  const InfoIconText({super.key, required this.iconPath, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(
          iconPath,
          height: 14,
          width: 14,
          colorFilter: const ColorFilter.mode(Color(0xFFE93D56), BlendMode.srcIn),
        ),
        SizedBox(width: 10),
        Text(label, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12.sp, color: Color(0xFFE93D56))),
      ],
    );
  }
}