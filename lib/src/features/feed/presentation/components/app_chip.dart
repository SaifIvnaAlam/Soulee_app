import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';

class AppChip extends StatelessWidget {
  const AppChip({super.key, required this.text, this.onTap, required this.isSelected, this.hasBorder = false});

  final String text;
  final VoidCallback? onTap;
  final bool isSelected;
  final bool hasBorder;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(50),
          border:
              hasBorder ? Border.all(width: 0.5, color: isSelected ? AppColors.primaryColor : Colors.black87) : null,
        ),
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Center(
          child: FittedBox(
            child: Text(
              text,
              style: AppTextStyles.switchTitle.copyWith(
                color: isSelected ? Colors.white : Colors.black87,
                fontSize: 12.sp,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
