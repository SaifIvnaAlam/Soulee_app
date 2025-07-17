import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soulee/l10n/app_localizations.dart';
import 'package:soulee/src/core/utility/app_colors.dart';

/// Enum for profile picture privacy options
enum ProfilePicturePrivacy { public, knots, onlyMe }

/// A selector UI for choosing profile picture privacy
class ProfilePicturePrivacySelector extends StatefulWidget {
  final ProfilePicturePrivacy initialPrivacy;
  final ValueChanged<ProfilePicturePrivacy> onPrivacySelected;

  const ProfilePicturePrivacySelector({super.key, required this.initialPrivacy, required this.onPrivacySelected});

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

  void _onSelect(ProfilePicturePrivacy newValue) {
    if (_selectedPrivacy != newValue) {
      setState(() {
        _selectedPrivacy = newValue;
      });
      widget.onPrivacySelected(newValue);
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    if (localizations == null) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(localizations.profilePicturePrivacy, style: Theme.of(context).textTheme.headlineSmall),
          SizedBox(height: 15.h),

          ...[
              _buildOption(
                value: ProfilePicturePrivacy.public,
                title: localizations.public,
                subtitle: localizations.publicDescription,
                icon: Icons.public,
              ),
              _buildOption(
                value: ProfilePicturePrivacy.knots,
                title: localizations.knots,
                subtitle: localizations.knotsDescription,
                icon: Icons.people,
              ),
              _buildOption(
                value: ProfilePicturePrivacy.onlyMe,
                title: localizations.onlyMe,
                subtitle: localizations.onlyMeDescription,
                icon: Icons.lock,
              ),
            ].expand((widget) => [widget, SizedBox(height: 10.h)]).toList()
            ..removeLast(),
        ],
      ),
    );
  }

  Widget _buildOption({
    required ProfilePicturePrivacy value,
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final isSelected = value == _selectedPrivacy;
    final color = isSelected ? AppColors.primaryColor : AppColors.gray200;

    return GestureDetector(
      onTap: () => _onSelect(value),
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryColor.withValues(alpha: 0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: color, width: 2.w),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? AppColors.primaryColor : AppColors.gray, size: 24.sp),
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
            if (isSelected) Icon(Icons.check_circle, color: AppColors.primaryColor, size: 24.sp),
          ],
        ),
      ),
    );
  }
}
