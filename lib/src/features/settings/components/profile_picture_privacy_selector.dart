import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soulee/l10n/app_localizations.dart';
import 'package:soulee/src/core/utility/app_colors.dart';

enum ProfilePicturePrivacy { public, knots, onlyMe }

class ProfilePicturePrivacySelector extends StatefulWidget {
  final ProfilePicturePrivacy initialPrivacy;
  final Function(ProfilePicturePrivacy) onPrivacySelected;

  const ProfilePicturePrivacySelector({
    super.key,
    required this.onPrivacySelected,
    this.initialPrivacy = ProfilePicturePrivacy.public,
  });

  @override
  State<ProfilePicturePrivacySelector> createState() => _ProfilePicturePrivacySelectorState();
}

class _ProfilePicturePrivacySelectorState extends State<ProfilePicturePrivacySelector> {
  late ProfilePicturePrivacy _selectedPrivacy;

  @override
  void initState() {
    super.initState();
    _selectedPrivacy = widget.initialPrivacy;
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context);
    if (appLocalizations == null) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(appLocalizations.profilePicturePrivacy, style: Theme.of(context).textTheme.headlineSmall),
          SizedBox(height: 15.h),
          _privacyOptionWidget(
            context,
            value: ProfilePicturePrivacy.public,
            title: appLocalizations.public,
            subtitle: appLocalizations.publicDescription,
            icon: Icons.public,
          ),
          SizedBox(height: 10.h),
          _privacyOptionWidget(
            context,
            value: ProfilePicturePrivacy.knots,
            title: appLocalizations.knots,
            subtitle: appLocalizations.knotsDescription,
            icon: Icons.people,
          ),
          SizedBox(height: 10.h),
          _privacyOptionWidget(
            context,
            value: ProfilePicturePrivacy.onlyMe,
            title: appLocalizations.onlyMe,
            subtitle: appLocalizations.onlyMeDescription,
            icon: Icons.lock,
          ),
        ],
      ),
    );
  }

  Widget _privacyOptionWidget(
    BuildContext context, {
    required ProfilePicturePrivacy value,
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final bool isSelected = _selectedPrivacy == value;
    final Color selectedColor = AppColors.primaryColor;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPrivacy = value;
        });
        // Notify the parent of the final selection.
        widget.onPrivacySelected(value);
      },
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: isSelected ? selectedColor.withAlpha(30) : Colors.transparent,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: isSelected ? selectedColor : AppColors.gray200, width: 2.w),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? selectedColor : AppColors.gray, size: 24.sp),
            SizedBox(width: 15.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600)),
                  SizedBox(height: 4.h),
                  Text(subtitle, style: TextStyle(color: AppColors.gray, fontSize: 14.sp)),
                ],
              ),
            ),
            if (isSelected) Icon(Icons.check_circle, color: selectedColor, size: 24.sp),
          ],
        ),
      ),
    );
  }
}
