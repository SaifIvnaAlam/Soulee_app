import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soulee/l10n/app_localizations.dart';
import 'package:soulee/src/core/utility/assets.dart';

class AvatarPicker extends StatefulWidget {
  final String gender;
  final Function(String) onAvatarSelected;

  const AvatarPicker({super.key, required this.gender, required this.onAvatarSelected});

  @override
  State<AvatarPicker> createState() => _AvatarPickerState();
}

class _AvatarPickerState extends State<AvatarPicker> {
  String? _selectedAvatar;

  // Avatar lists
  final List<String> _maleAvatars = [
    Assets.malePlaceholder1Png,
    Assets.malePlaceholder2Png,
    Assets.malePlaceholder3Png,
    Assets.malePlaceholder4Png,
    Assets.malePlaceholder5Png,
    Assets.malePlaceholder6Png,
    Assets.malePlaceholder7Png,
    Assets.malePlaceholder8Png,
    Assets.malePlaceholder9Png,
    Assets.malePlaceholder10Png,
  ];

  final List<String> _femaleAvatars = [
    Assets.femalePlaceholder1Png,
    Assets.femalePlaceholder2Png,
    Assets.femalePlaceholder3Png,
    Assets.femalePlaceholder4Png,
    Assets.femalePlaceholder5Png,
    Assets.femalePlaceholder6Png,
    Assets.femalePlaceholder7Png,
    Assets.femalePlaceholder8Png,
    Assets.femalePlaceholder9Png,
    Assets.femalePlaceholder10Png,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final avatars = widget.gender == 'Male' ? _maleAvatars : _femaleAvatars;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.chooseYourAvatar,
          style: TextStyle(fontSize: 16.sp, fontFamily: 'Poppins', fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 80,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: avatars.length,
            itemBuilder: (context, index) {
              final avatar = avatars[index];
              final isSelected = _selectedAvatar == avatar;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedAvatar = avatar;
                  });
                  widget.onAvatarSelected(avatar);
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: isSelected ? Border.all(color: Colors.redAccent, width: 3) : null,
                  ),
                  child: CircleAvatar(radius: 40, backgroundImage: AssetImage(avatar)),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
