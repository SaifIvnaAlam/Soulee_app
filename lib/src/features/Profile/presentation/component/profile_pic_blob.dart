import 'package:flutter/material.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:widget_mask/widget_mask.dart';

class ProfilePicBlob extends StatelessWidget {
  ProfilePicBlob({super.key, required this.profilePicUrl, this.size = 60});

  final String? profilePicUrl;
  final double size;
  static const _placeholderPath = Assets.malePng;

  bool get _isValidUrl {
    final trimmed = profilePicUrl?.trim() ?? "";
    final uri = Uri.tryParse(trimmed);
    return trimmed.isNotEmpty && uri != null && uri.hasScheme && (uri.host.isNotEmpty);
  }

  @override
  Widget build(BuildContext context) {
    final String imageSource = _isValidUrl ? profilePicUrl! : _placeholderPath;
    final bool isNetworkImage = _isValidUrl;

    return SizedBox(
      width: size,
      height: size,
      child: WidgetMask(
        blendMode: BlendMode.srcATop,
        childSaveLayer: true,
        mask: SizedBox(
          width: size,
          height: size,
          child:
              isNetworkImage
                  ? Image.network(
                    imageSource,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Image.asset(_placeholderPath, fit: BoxFit.cover),
                  )
                  : Image.asset(imageSource, fit: BoxFit.cover),
        ),
        child: Image.asset(Assets.ProfilePicBlobPng, width: size, height: size, fit: BoxFit.cover),
      ),
    );
  }
}
