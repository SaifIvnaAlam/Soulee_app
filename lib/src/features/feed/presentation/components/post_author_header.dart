import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/features/Profile/presentation/component/profile_pic_blob.dart';
import 'package:soulee/src/features/feed/application/profile_pic_cubit/profile_pic_cubit.dart';
import 'package:soulee/src/features/feed/presentation/components/privacy_dropdown.dart';

class PostAuthorHeader extends StatelessWidget {
  final PostPrivacy selectedPrivacy;
  final ValueChanged<PostPrivacy?> onPrivacyChanged;
  const PostAuthorHeader({required this.selectedPrivacy, required this.onPrivacyChanged});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfilePicCubit, ProfilePicState>(
      builder: (context, state) {
        return state.map(
          loading:
              (_) => const Row(
                children: [
                  CircleAvatar(radius: 25, backgroundColor: Colors.black12),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [SizedBox(height: 16, width: 80, child: LinearProgressIndicator())],
                  ),
                ],
              ),
          loaded:
              (value) => Row(
                children: [
                  ProfilePicBlob(profilePicUrl: value.user.imageUrl, size: 50),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(value.user.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      PrivacyDropdown(value: selectedPrivacy, onChanged: onPrivacyChanged),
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
