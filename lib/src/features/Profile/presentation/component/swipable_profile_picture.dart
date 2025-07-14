import 'dart:io';

import 'package:flutter/material.dart';
import 'package:soulee/src/core/helpers/public_avatar_helper.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/Profile/presentation/component/profile_pic_blob.dart';

class SwipeableProfilePicture extends StatefulWidget {
  final String profileImage;
  final bool isFemale;
  final String? publicAvatar;
  final File? mediaFile;

  const SwipeableProfilePicture({
    required this.profileImage,
    required this.isFemale,
    required this.publicAvatar,
    required this.mediaFile,
  });

  @override
  _SwipeableProfilePictureState createState() => _SwipeableProfilePictureState();
}

class _SwipeableProfilePictureState extends State<SwipeableProfilePicture> {
  late final List<Widget> _pages;
  final PageController _controller = PageController();
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();

    // Prepare profile picture source
    String profilePicUrl =
        widget.mediaFile?.path.isNotEmpty == true
            ? widget.mediaFile!.path
            : widget.profileImage.isNotEmpty
            ? widget.profileImage
            : widget.isFemale
            ? Assets.femalePng
            : Assets.malePng;

    _pages = [
      Center(child: ProfilePicBlob(profilePicUrl: profilePicUrl, size: 120)),
      if (widget.publicAvatar != null && widget.publicAvatar!.isNotEmpty)
        Center(
          child: ProfilePicBlob(profilePicUrl: PublicAvatarHelper().getAssetPath(widget.publicAvatar!), size: 120),
        ),
    ];
  }

  Widget _buildDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        _pages.length,
        (index) => AnimatedContainer(
          duration: Duration(milliseconds: 300),
          margin: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          width: _currentIndex == index ? 12 : 8,
          height: _currentIndex == index ? 12 : 8,
          decoration: BoxDecoration(
            color: _currentIndex == index ? AppColors.primaryColor : AppColors.gray,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 160, // Adjust based on content
          child: PageView.builder(
            controller: _controller,
            itemCount: _pages.length,
            onPageChanged: (index) => setState(() => _currentIndex = index),
            itemBuilder: (context, index) => _pages[index],
          ),
        ),
        _buildDots(),
      ],
    );
  }
}
