import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/features/Profile/presentation/components/info_icon_text.dart';
import 'package:soulee/src/features/Profile/presentation/components/tab_button.dart';
import 'package:soulee/src/features/Profile/presentation/profile_page.dart';
import 'package:soulee/src/features/Profile/presentation/update_profile_page.dart';

import '../../../../core/utility/assets.dart';
import '../../../feed/presentation/create_post_page.dart';

class IndividualProfileSection extends StatelessWidget {
  const IndividualProfileSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Profile", style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 18)),
              TextButton(
                onPressed: () {
                  context.pushNamed(UpdateProfilePage.route);
                },
                child: Row(
                  spacing: 8,
                  children: [
                    Text('Edit', style: TextStyle(color: Colors.black, fontSize: 14)),
                    SvgPicture.asset('assets/icons/profile_edit.svg', height: 14),
                  ],
                ),
              ),
            ],
          ),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.gray),
              borderRadius: BorderRadius.circular(10),
            ),
            padding: EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InfoIconText(iconPath: Assets.ageSvg, label: ProfilePage.ageLabel),
                    const SizedBox(height: 16),
                    InfoIconText(iconPath: Assets.dateOfBirthSvg, label: ProfilePage.dateOfBirthLabel),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InfoIconText(iconPath: Assets.furParentSvg, label: ProfilePage.furParentLabel),
                    const SizedBox(height: 16),
                    InfoIconText(iconPath: Assets.genderSvg, label: ProfilePage.genderLabel),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    tabButton(
                      "POST",
                      isActive: true,
                      onTap: () {
                        context.pushNamed(CreatePostPage.route);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
