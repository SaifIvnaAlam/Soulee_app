import 'package:flutter/material.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';

class PrivacyDropdown extends StatelessWidget {
  final PostPrivacy value;
  final ValueChanged<PostPrivacy?> onChanged;
  const PrivacyDropdown({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(20)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<PostPrivacy>(
          value: value,
          icon: const Icon(Icons.arrow_drop_down, size: 20, color: Colors.black54),
          items:
              PostPrivacy.values.map((PostPrivacy privacy) {
                return DropdownMenuItem<PostPrivacy>(
                  value: privacy,
                  child: Row(
                    children: [
                      Icon(privacy.icon, size: 16, color: Colors.black54),
                      const SizedBox(width: 6),
                      Text(
                        privacy.displayName,
                        style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.black87),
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
