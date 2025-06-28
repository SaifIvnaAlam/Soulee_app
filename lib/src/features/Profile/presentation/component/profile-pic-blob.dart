import 'package:flutter/material.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/feed/presentation/components/app_image_viewer.dart';
import 'package:widget_mask/widget_mask.dart';

class ProfilePicBlob extends StatelessWidget {
  ProfilePicBlob({super.key, required this.profilePicUrl, this.size = 60});

  final String profilePicUrl;
  final double size;
  static const _placeholderPath = 'assets/icons/boy_placeholder.png';

  bool get _isValidUrl {
    final trimmed = profilePicUrl.trim();
    final uri = Uri.tryParse(trimmed);
    return trimmed.isNotEmpty && uri != null && uri.hasScheme && (uri.host.isNotEmpty);
  }

  @override
  Widget build(BuildContext context) {
    final displayUrl = _isValidUrl ? profilePicUrl : _placeholderPath;

    return SizedBox(
      width: size,
      height: size,
      child: WidgetMask(
        blendMode: BlendMode.srcATop,
        childSaveLayer: true,
        mask: SizedBox(width: size, height: size, child: AppImageViewer(displayUrl, fit: BoxFit.contain)),
        child: Image.asset(Assets.ProfilePicBlobPng, width: size, height: size, fit: BoxFit.cover),
      ),
    );
  }
}
