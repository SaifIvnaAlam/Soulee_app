import 'dart:developer';
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/Profile/application/profile_cubit/profile_cubit.dart';
import 'package:soulee/src/features/Profile/application/profile_image_cubit/profile_image_cubit.dart';
import 'package:soulee/src/features/Profile/presentation/component/profile_pic_blob.dart';

class ProfileAndCoverImage extends StatefulWidget {
  final String profileImage, coverImage;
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
      // _mediaFile = null;
      // _mediaFileCover = null;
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
              //loading stack
              GestureDetector(
                onTap: () {
                  _showImageBottomSheet(context, isCoverImage: true);
                },
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Stack(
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
                                // onTap: () => _pickMedia(isCoverImage: true),
                                child: Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Icon(Icons.camera_alt, color: Colors.white, size: 24),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    if (isLoading) CircularProgressIndicator(),
                  ],
                ),
              ),
              Transform.translate(
                offset: Offset(widget.isCenterImage ? 0 : -130, -65),
                //loading stack
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        _showImageBottomSheet(context, isCoverImage: false);
                      },
                      child: Stack(
                        alignment: Alignment.bottomRight,
                        clipBehavior: Clip.none,
                        children: [
                          // CircleAvatar(
                          //   radius: 72,
                          //   backgroundColor: isUpdatingProfileImage ? AppColors.primaryColor : Colors.transparent,
                          //   child: CircleAvatar(radius: 65, backgroundImage: profileImageProvider),
                          // ),
                          ProfilePicBlob(
                            profilePicUrl:
                                _mediaFile?.path ??
                                (widget.profileImage.isNotEmpty
                                    ? widget.profileImage
                                    : (widget.isFemale ? Assets.femalePng : Assets.malePng)),
                            size: 120,
                          ),
                          if (widget.isCurrentUser && !isLoading)
                            Material(
                              color: Colors.white.withValues(alpha: 0.33),
                              shape: const CircleBorder(),
                              elevation: 2,
                              child: InkWell(
                                customBorder: const CircleBorder(),
                                // onTap: () => _pickMedia(isCoverImage: false),
                                child: Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Icon(Icons.camera_alt, color: Colors.white, size: 20),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (isLoading) CircularProgressIndicator(),
                  ],
                ),
              ),
              Transform.translate(
                offset: Offset(0, -60),
                child: AnimatedSize(
                  duration: Durations.medium3,
                  child: SizedBox(
                    height: (isUpdatingProfileImage || isUpdatingCoverImage) ? null : 0,
                    child: Row(
                      spacing: 12,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            _mediaFile = null;
                            _mediaFileCover = null;
                            _clearValues();
                          },
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(100),
                              side: BorderSide(width: 2, color: AppColors.primaryColor),
                            ),
                          ),
                          child: Text('Cancel', style: AppTextStyles.buttonText.copyWith(color: Colors.black)),
                        ),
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
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            backgroundColor: AppColors.primaryColor,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                          ),
                          child: Text('Confirm', style: AppTextStyles.buttonText),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<dynamic> _showImageBottomSheet(BuildContext context, {required bool isCoverImage}) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(18.r))),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.r, vertical: 24.r),
          child: Column(
            spacing: 8.r,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                onTap: () {
                  //isCoverImage
                },
                leading: SvgPicture.asset(Assets.userSvg),
                title: Text('View Profile Picture'),
              ),
              ListTile(
                onTap: () {
                  context.pop();
                  _pickMedia(isCoverImage: isCoverImage);
                },
                leading: SvgPicture.asset(Assets.imageUploadSvg),
                title: Text('Upload Profile Picture'),
              ),
            ],
          ),
        );
      },
    );
  }
}
