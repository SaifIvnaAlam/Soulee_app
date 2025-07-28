import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';

class InfoIconText extends StatelessWidget {
  final String iconPath;
  final String label;

  const InfoIconText({super.key, required this.iconPath, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 10.w,
      children: [
        SvgPicture.asset(
          iconPath,
          height: 16.r,
          width: 16.r,
          colorFilter: ColorFilter.mode(AppColors.primaryColor, BlendMode.srcIn),
        ),
        Expanded(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.bodyPeragraphGray.copyWith(color: AppColors.black800),
          ),
        ),
      ],
    );
  }
}
