import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/Profile/presentation/component/profile_pic_blob.dart';
import 'package:soulee/src/features/feed/application/profile_pic_cubit/profile_pic_cubit.dart';
import 'package:soulee/src/features/feed/presentation/components/privacy_dropdown.dart';

class UserHeader extends StatelessWidget {
  final PostPrivacy selectedPrivacy;
  final ValueChanged<PostPrivacy?> onPrivacyChanged;
  final bool canSetPrivacy;
  const UserHeader({required this.selectedPrivacy, required this.onPrivacyChanged, required this.canSetPrivacy});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfilePicCubit, ProfilePicState>(
      builder: (context, state) {
        return state.map(
          loading: (_) => SizedBox.shrink(),
          loaded:
              (value) => Row(
                children: [
                  ProfilePicBlob(profilePicUrl: value.user.imageUrl, size: 64),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 4,
                    children: [
                      Text(value.user.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18)),
                      Visibility(
                        visible: canSetPrivacy,
                        replacement: _bindedPrivacy(selectedPrivacy),
                        child: PrivacyDropdown(value: selectedPrivacy, onChanged: onPrivacyChanged),
                      ),
                    ],
                  ),
                ],
              ),
          error: (value) => const Row(children: [Text('Could not load user')]),
        );
      },
    );
  }

  Row _bindedPrivacy(PostPrivacy privacy) {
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

    return Row(
      spacing: 6,
      children: [
        SvgPicture.asset(_getPrivacyIcon(selectedPrivacy), height: 16.sp),
        Text(
          _getPrivacyName(selectedPrivacy),
          style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w200, color: Colors.black87),
        ),
      ],
    );
  }
}
