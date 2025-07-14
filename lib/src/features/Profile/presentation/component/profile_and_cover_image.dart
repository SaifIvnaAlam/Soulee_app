import 'dart:developer';
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/Profile/application/profile_cubit/profile_cubit.dart';
import 'package:soulee/src/features/Profile/application/profile_image_cubit/profile_image_cubit.dart';
import 'package:soulee/src/features/Profile/presentation/component/swipable_profile_picture.dart';

class ProfileAndCoverImage extends StatefulWidget {
  final String profileImage, coverImage;
  final String? publicAvatar;
  final bool isCurrentUser;
  final bool isCenterImage;
  final bool isFemale;

  const ProfileAndCoverImage({
    super.key,
    required this.profileImage,
    required this.coverImage,
    required this.isCurrentUser,
    required this.isCenterImage,
    required this.isFemale,
    this.publicAvatar,
  });

  @override
  State<ProfileAndCoverImage> createState() => _ProfileAndCoverImageState();
}

class _ProfileAndCoverImageState extends State<ProfileAndCoverImage> {
  File? _mediaFile, _mediaFileCover;
  bool isUpdatingProfileImage = false;
  bool isUpdatingCoverImage = false;
  Future<void> _pickMedia({required bool isCoverImage}) async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);

    log('pickedFile: ${pickedFile}');

    if (pickedFile != null) {
      setState(() {
        if (isCoverImage) {
          _mediaFileCover = File(pickedFile.path);
          isUpdatingCoverImage = true;
        } else {
          _mediaFile = File(pickedFile.path);
          isUpdatingProfileImage = true;
        }
      });
    }

    log('profile image: ${_mediaFile?.path}, cover image: ${_mediaFileCover?.path}');
  }

  bool isLoading = false;
  _setIsLoading(bool val) {
    setState(() {
      isLoading = val;
    });
  }

  _clearValues() {
    setState(() {
      _mediaFile = null;
      _mediaFileCover = null;
      isUpdatingCoverImage = false;
      isUpdatingProfileImage = false;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    ImageProvider profileImageProvider;
    if (_mediaFile != null) {
      profileImageProvider = FileImage(_mediaFile!);
    } else if (widget.profileImage.isNotEmpty) {
      profileImageProvider = CachedNetworkImageProvider(widget.profileImage);
    } else {
      profileImageProvider = AssetImage(widget.isFemale ? Assets.femalePng : Assets.malePng);
    }

    ImageProvider coverImageProvider;
    if (_mediaFileCover != null) {
      coverImageProvider = FileImage(_mediaFileCover!);
    } else if (widget.coverImage.isNotEmpty) {
      coverImageProvider = CachedNetworkImageProvider(widget.coverImage);
    } else {
      coverImageProvider = const AssetImage('assets/images/mediacontrol.png');
    }

    return BlocProvider(
      create: (context) => ProfileImageCubit(),
      child: BlocConsumer<ProfileImageCubit, ProfileImageState>(
        listener: (context, state) {
          state.map(
            initial: (_) {},
            loadingProfileImage: (_) {
              _setIsLoading(true);
            },
            loadingCoverImage: (_) {
              _setIsLoading(true);
            },
            success: (_) {
              // //TODO update locally instead of calling api
              _clearValues();
              context.read<ProfileCubit>().getUserInfo();
            },
            error: (_) {},
          );
        },
        builder: (context, state) {
          return Column(
            children: [
              SizedBox(
                height: 300,
                child: Stack(
                  alignment: Alignment.topCenter,
                  clipBehavior: Clip.none,
                  children: [
                    // Cover Image
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          Container(
                            height: 225,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: AppColors.primaryColor.withValues(alpha: 0.33),
                              border: Border.all(
                                color: isUpdatingCoverImage ? AppColors.primaryColor : Colors.transparent,
                                width: 5,
                              ),
                              image: DecorationImage(
                                image: coverImageProvider,
                                fit: (_mediaFileCover != null || (widget.coverImage.isNotEmpty)) ? BoxFit.cover : null,
                              ),
                            ),
                          ),
                          if (widget.isCurrentUser && !isLoading)
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Material(
                                color: Colors.white.withValues(alpha: 0.33),
                                shape: const CircleBorder(),
                                elevation: 2,
                                child: InkWell(
                                  customBorder: const CircleBorder(),
                                  onTap: () => _pickMedia(isCoverImage: true),
                                  child: const Padding(
                                    padding: EdgeInsets.all(8),
                                    child: Icon(Icons.camera_alt, color: Colors.white, size: 24),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),

                    // Profile Picture
                    Positioned(
                      top: 140,
                      child: SwipeableProfilePicture(
                        profileImage: widget.profileImage,
                        isFemale: widget.isFemale,
                        publicAvatar: widget.publicAvatar,
                        mediaFile: _mediaFile,
                        isCurrentUser: widget.isCurrentUser,
                        isLoading: isLoading,
                        onPickMedia: () => _pickMedia(isCoverImage: false),
                      ),
                    ),
                  ],
                ),
              ),
              // Confirm/Cancel Buttons
              AnimatedSize(
                duration: const Duration(milliseconds: 300),
                child:
                    (isUpdatingProfileImage || isUpdatingCoverImage)
                        ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              onPressed: _clearValues,
                              child: Text('Cancel', style: AppTextStyles.buttonText.copyWith(color: Colors.black)),
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(100),
                                  side: BorderSide(width: 2, color: AppColors.primaryColor),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            ElevatedButton(
                              onPressed: () {
                                if (isUpdatingProfileImage)
                                  context.read<ProfileImageCubit>().updateUserImage(
                                    _mediaFile?.path ?? '',
                                    isCoverImage: false,
                                  );
                                if (isUpdatingCoverImage)
                                  context.read<ProfileImageCubit>().updateUserImage(
                                    _mediaFileCover?.path ?? '',
                                    isCoverImage: true,
                                  );
                              },
                              child: Text('Confirm', style: AppTextStyles.buttonText),
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor: AppColors.primaryColor,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                              ),
                            ),
                          ],
                        )
                        : const SizedBox.shrink(),
              ),
              const SizedBox(height: 50),
            ],
          );
        },
      ),
    );
  }
}
