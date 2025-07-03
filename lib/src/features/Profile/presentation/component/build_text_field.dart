import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soulee/src/core/utility/app_colors.dart';

class BuildTextField extends StatelessWidget {
  const BuildTextField({
    super.key,
    this.label,
    required this.controller,
    this.icon,
    this.readOnly = false,
    this.onTap,
    this.hintText,
  });

  final String? label, hintText;
  final TextEditingController controller;
  final IconData? icon;
  final bool readOnly;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(label ?? '', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500)),
          const SizedBox(height: 6),
        ],
        TextField(
          onTap: onTap,
          controller: controller,
          readOnly: readOnly,
          enabled: !readOnly,
          decoration: InputDecoration(
            prefixIcon: icon != null ? Icon(icon) : null,
            hintText: hintText,
            // filled: true,
            // fillColor: AppColors.gray200,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade50),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.primaryColor),
            ),
          ),
        ),
      ],
    );
  }
}
