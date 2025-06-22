import 'package:flutter/material.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/feed/presentation/components/app_image_viewer.dart';
import 'package:widget_mask/widget_mask.dart';

class ProfilePicBlob extends StatelessWidget {
  const ProfilePicBlob({super.key, required this.profilePicUrl});

  final String profilePicUrl;

  @override
  Widget build(BuildContext context) {
    return WidgetMask(
      blendMode: BlendMode.srcATop,
      childSaveLayer: true,
      mask: AppImageViewer(profilePicUrl, fit: BoxFit.contain),
      child: Image.asset(Assets.ProfilePicBlobPng),
    );
  }
}
