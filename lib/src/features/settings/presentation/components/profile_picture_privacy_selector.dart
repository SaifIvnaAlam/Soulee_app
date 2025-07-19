import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soulee/l10n/app_localizations.dart';
import 'package:soulee/src/core/utility/app_colors.dart';

enum ProfilePicturePrivacy { public, knots, onlyMe }

class ProfilePicturePrivacySelector extends StatelessWidget {
  final ProfilePicturePrivacy initialPrivacy;
  final ValueChanged<ProfilePicturePrivacy> onPrivacySelected;

  const ProfilePicturePrivacySelector({super.key, required this.initialPrivacy, required this.onPrivacySelected});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    if (localizations == null) return const SizedBox.shrink();

    final Map<ProfilePicturePrivacy, (String, String)> privacyOptions = {
      ProfilePicturePrivacy.public: (localizations.public, localizations.publicDescription),
      ProfilePicturePrivacy.knots: (localizations.knots, localizations.knotsDescription),
      ProfilePicturePrivacy.onlyMe: (localizations.onlyMe, localizations.onlyMeDescription),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(localizations.profilePicturePrivacy, style: Theme.of(context).textTheme.headlineSmall),
        SizedBox(height: 12.h),
        DropdownButtonFormField<ProfilePicturePrivacy>(
          value: initialPrivacy,
          onChanged: (value) {
            if (value != null) onPrivacySelected(value);
          },
          isExpanded: true,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColors.primaryColor, width: 2.0),
            ),
          ),
          selectedItemBuilder: (context) {
            return ProfilePicturePrivacy.values.map((privacy) {
              final title = privacyOptions[privacy]!.$1;
              return Align(alignment: Alignment.centerLeft, child: Text(title));
            }).toList();
          },
          items:
              ProfilePicturePrivacy.values.asMap().entries.map((entry) {
                final index = entry.key;
                final privacy = entry.value;
                final isLast = index == ProfilePicturePrivacy.values.length - 1;

                final title = privacyOptions[privacy]!.$1;
                final subtitle = privacyOptions[privacy]!.$2;

                return DropdownMenuItem(
                  value: privacy,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600)),
                      SizedBox(height: 2.h),
                      Text(subtitle, style: TextStyle(fontSize: 13.sp, color: AppColors.gray)),
                      if (!isLast) SizedBox(height: 12.h),
                    ],
                  ),
                );
              }).toList(),
        ),
      ],
    );
  }
}
