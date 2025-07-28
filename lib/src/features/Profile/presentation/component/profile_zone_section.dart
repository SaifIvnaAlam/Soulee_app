import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';

class ProfileZoneSection extends StatelessWidget {
  const ProfileZoneSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        spacing: 6.r,
        mainAxisSize: MainAxisSize.min,
        children: [
          _label(),
          Text('No zones joined. Keep exploring!'),
          SizedBox(),
          // GridView.builder(
          //   shrinkWrap: true,
          //   physics: const NeverScrollableScrollPhysics(),
          //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          //     crossAxisCount: 2,
          //     crossAxisSpacing: 14.r,
          //     mainAxisSpacing: 14.r,
          //     childAspectRatio: 1.65,
          //   ),
          //   itemCount: 4,
          //   itemBuilder: (context, i) {
          //     return _zoneTile(bgImage: 'assets/images/zone_bg.jpg', text: 'Mohakhakli Fun Parants zone');
          //   },
          // ),
        ],
      ),
    );
  }

  Row _label() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Zones', style: AppTextStyles.buttonText.copyWith(color: AppColors.black800)),
        // TextButton(
        //   onPressed: () {
        //     //
        //   },
        //   child: Text(
        //     'See More',
        //     style: AppTextStyles.appBarTitle.copyWith(
        //       fontSize: 12.sp,
        //       fontWeight: FontWeight.w400,
        //       color: AppColors.black800,
        //     ),
        //   ),
        // ),
      ],
    );
  }

  ClipRRect _zoneTile({required String bgImage, required String text}) {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(12.r),
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(bgImage),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black.withValues(alpha: 0.42), BlendMode.darken),
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 22.h),
        child: SizedBox(
          width: double.infinity,
          child: Center(
            child: Text(
              text,
              textAlign: TextAlign.center,
              maxLines: 3,
              style: AppTextStyles.buttonText.copyWith(fontSize: 14.sp, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
