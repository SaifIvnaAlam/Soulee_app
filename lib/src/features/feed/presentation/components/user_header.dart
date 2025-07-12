import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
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
                      if (canSetPrivacy) PrivacyDropdown(value: selectedPrivacy, onChanged: onPrivacyChanged),
                    ],
                  ),
                ],
              ),
          error: (value) => const Row(children: [Text('Could not load user')]),
        );
      },
    );
  }
}
