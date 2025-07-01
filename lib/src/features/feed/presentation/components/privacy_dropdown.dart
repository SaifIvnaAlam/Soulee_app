import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';

class PrivacyDropdown extends StatelessWidget {
  final PostPrivacy value;
  final ValueChanged<PostPrivacy?> onChanged;
  const PrivacyDropdown({required this.value, required this.onChanged});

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

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 0),
      decoration: BoxDecoration(color: AppColors.gray200, borderRadius: BorderRadius.circular(10)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<PostPrivacy>(
          value: value,
          icon: const Icon(Icons.keyboard_arrow_down_outlined, size: 24, color: Colors.black87),
          dropdownColor: Colors.white,
          items:
              PostPrivacy.values.map((PostPrivacy privacy) {
                return DropdownMenuItem<PostPrivacy>(
                  value: privacy,
                  child: Row(
                    children: [
                      SvgPicture.asset(_getPrivacyIcon(privacy)),

                      const SizedBox(width: 6),
                      Text(
                        _getPrivacyName(privacy),
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w200, color: Colors.black87),
                      ),
                    ],
                  ),
                );
              }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
