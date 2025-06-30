import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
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
        case PostPrivacy.Global:
          return Assets.globeSvg;
        case PostPrivacy.Knots:
          return Assets.knotsSvg;
        case PostPrivacy.OnlyMe:
          return Assets.onlyMeSvg;
      }
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(10)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<PostPrivacy>(
          value: value,
          icon: const Icon(Icons.keyboard_arrow_down_outlined, size: 30, color: Colors.black54),
          items:
              PostPrivacy.values.map((PostPrivacy privacy) {
                return DropdownMenuItem<PostPrivacy>(
                  value: privacy,
                  child: Row(
                    children: [
                      SvgPicture.asset(_getPrivacyIcon(privacy)),

                      const SizedBox(width: 6),
                      Text(privacy.name, style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.black87)),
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
