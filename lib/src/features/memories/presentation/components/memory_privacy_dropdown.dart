import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/core/utility/components/app_drop_down.dart';

class MemoryPrivacyDropdown extends StatelessWidget {
  const MemoryPrivacyDropdown({super.key, required this.value, required this.onChanged});

  final PostPrivacy value;
  final void Function(dynamic)? onChanged;

  @override
  Widget build(BuildContext context) {
    _getPrivacyIcon(PostPrivacy privacy) {
      switch (privacy) {
        case PostPrivacy.GLOBAL:
          return Assets.globeSvg;
        case PostPrivacy.KNOTS:
          return Assets.knotsSvg;
        case PostPrivacy.ONLYME:
          return Assets.onlyMeSvg;
      }
    }

    _getPrivacyName(PostPrivacy privacy) {
      switch (privacy) {
        case PostPrivacy.GLOBAL:
          return "Global";
        case PostPrivacy.KNOTS:
          return "Knots";
        case PostPrivacy.ONLYME:
          return "Only Me";
      }
    }

    final TextStyle btnStyle = AppTextStyles.buttonText.copyWith(fontSize: 12.sp, fontWeight: FontWeight.w400);

    return AppDropDown(
      buttonHeight: 30.h,
      buttonWidth: 100.w,
      value: value,
      valueStyle: btnStyle,
      hintText: 'Privacy',
      onChanged: onChanged,
      bgColor: Color(0xFFEEEEEE).withValues(alpha: 0.1),
      borderColor: Color(0xFFEEEEEE).withValues(alpha: 0.1),
      iconColor: Colors.white,
      dropdownColor: Colors.black54,
      buttonPadding: EdgeInsets.symmetric(horizontal: 6.w),
      iconSize: 12.sp,
      items:
          PostPrivacy.values.map<DropdownMenuItem>((value) {
            return DropdownMenuItem(
              value: value,
              child: Row(
                children: [
                  SvgPicture.asset(
                    _getPrivacyIcon(value),
                    colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
                    height: 12.sp,
                    width: 12.sp,
                  ),
                  const SizedBox(width: 6),
                  Text(_getPrivacyName(value), style: btnStyle),
                ],
              ),
            );
          }).toList(),
    );
  }
}
