import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_button.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/Profile/infrastructure/profile_repository.dart';
import 'package:soulee/src/features/Profile/presentation/component/build_text_field.dart';

class ProfileInsightSection extends StatefulWidget {
  const ProfileInsightSection({super.key, required this.isCurrentUser, required this.insight});

  final bool isCurrentUser;
  final String? insight;

  @override
  State<ProfileInsightSection> createState() => _ProfileInsightSectionState();
}

class _ProfileInsightSectionState extends State<ProfileInsightSection> {
  String? userInsight;
  final userInsightTEC = TextEditingController();
  bool hasInsight = false;
  updateUserInsight(String val) {
    setState(() {
      userInsight = val;
      hasInsight = val.isNotEmpty;
    });
  }

  @override
  void initState() {
    super.initState();

    userInsightTEC.text = widget.insight ?? '';
    userInsight = widget.insight;
    hasInsight = widget.insight?.isNotEmpty ?? false;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isCurrentUser) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: GestureDetector(
          onTap: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(18.r))),
              builder: (context) {
                return Padding(
                  padding: EdgeInsets.all(24.r),
                  child: Column(
                    spacing: 12,
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Lines', style: AppTextStyles.title.copyWith(color: AppColors.primaryColor)),
                      BuildTextField(controller: userInsightTEC, hintText: 'Add Lines'),
                      Row(
                        spacing: 14.r,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AppButton(onTap: context.pop, label: 'Cancel', isOutlined: true),
                          AppButton(
                            onTap: () {
                              //TODO check if works
                              updateUserInsight(userInsightTEC.text);
                              context.pop();
                              ProfileRepository().updateInsight(userInsightTEC.text);
                            },
                            label: 'Update',
                            isOutlined: false,
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          },
          child:
              hasInsight
                  ? _buildInsight()
                  : Card(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12.r)),
                    child: Padding(
                      padding: EdgeInsets.all(22.r),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Row(
                              spacing: 12.r,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SvgPicture.asset(Assets.addSvg),
                                Text('Add Lines', style: AppTextStyles.title),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                        ],
                      ),
                    ),
                  ),
        ),
      );
    } else {
      return Visibility(
        visible: hasInsight,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Insight", style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 18.sp)),
              SizedBox(height: 8),
              Center(
                child: Text(
                  widget.insight ?? '',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 26.sp, color: AppColors.primaryColor),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      );
    }
  }

  Widget _buildInsight() {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(12.r),
      child: Stack(
        alignment: Alignment.topRight,
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: const AssetImage('assets/images/insight_bg.jpg'),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(Colors.black.withValues(alpha: 0.42), BlendMode.darken),
              ),
            ),
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 22.h),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                spacing: 12.r,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Lines',
                    style: AppTextStyles.title.copyWith(fontWeight: FontWeight.w600, color: AppColors.primaryColor),
                  ),
                  Text(
                    '"$userInsight"',
                    textAlign: TextAlign.center,
                    maxLines: 3,
                    style: AppTextStyles.buttonText.copyWith(fontWeight: FontWeight.w500, fontSize: 20.sp),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SvgPicture.asset(Assets.profileEditSvg, height: 14, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
