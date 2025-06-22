import 'dart:developer';
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:soulee/src/core/helpers/helpers.dart';
import 'package:soulee/src/core/helpers/hive_helper.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/Profile/application/profile_cubit/profile_cubit.dart';
import 'package:soulee/src/features/Profile/presentation/component/info_icon_text.dart';
import 'package:soulee/src/features/Profile/presentation/component/profile_edit_btn.dart';
import 'package:soulee/src/features/Profile/presentation/profile_update_page.dart';
import 'package:soulee/src/features/auth/domain/models/content_creator_profile.dart';
import 'package:soulee/src/features/auth/presentation/components/app_app_bar.dart';
import 'package:soulee/src/features/feed/application/fetch_user_post_cubit/fetch_user_post_cubit.dart';
import 'package:soulee/src/features/feed/presentation/components/post_actions.dart';
import 'package:soulee/src/features/feed/presentation/components/post_card.dart';

class ContentCreatorProfilePage extends StatefulWidget {
  static const String route = 'content_creator_profile_page';
  const ContentCreatorProfilePage({super.key, required this.user, this.contentCreator});

  final Userx user;
  final ContentCreatorProfile? contentCreator;

  @override
  State<ContentCreatorProfilePage> createState() => _ContentCreatorProfilePageState();
}

class _ContentCreatorProfilePageState extends State<ContentCreatorProfilePage> {
  int selectedCategory = 0;
  bool isCurentUser = false;
  _checkCurentUser() async {
    String? currentUserId = await HiveHelper.getCurrentUserId();
    isCurentUser = widget.user.uuid == currentUserId;
    setState(() {});
  }

  File? _mediaFile, _mediaFileCover;
  Future<void> _pickMedia({required bool isCoverImage}) async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);

    log('pickedFile: ${pickedFile}');

    if (pickedFile != null) {
      setState(() {
        if (isCoverImage)
          _mediaFileCover = File(pickedFile.path);
        else
          _mediaFile = File(pickedFile.path);
      });
      context.read<ProfileCubit>().updateUserImage(
        isCoverImage ? (_mediaFileCover?.path ?? '') : (_mediaFile?.path ?? ''),
        isCoverImage: isCoverImage,
      );
    }

    log('profile image: ${_mediaFile?.path}, cover image: ${_mediaFileCover?.path}');
  }

  @override
  void initState() {
    log('UserType: ${widget.user.userType}');
    _checkCurentUser();
    context.read<FetchUserPostsCubit>().fetchPosts(widget.user.uuid);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBar(title: 'Profile'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                _coverAndProfileImage(isCurrentUser: isCurentUser),
                Positioned(
                  bottom: 75,
                  right: 12,
                  child: OutlinedButton(
                    onPressed: () {
                      // Follow logic
                    },
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      side: BorderSide(color: AppColors.primaryColor),
                      backgroundColor: AppColors.primaryColor,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                    child: Text(
                      isCurentUser ? 'Post' : 'Follow',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ],
            ),
            Transform.translate(
              offset: Offset(0, -50),
              child: Column(
                spacing: 12,
                children: [
                  _otherUsersOverview(isCurentUser),
                  _contentCreatorProfileSection(),
                  SizedBox(height: 16),
                  _buildFeedPosts(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _otherUsersOverview(bool isCurrentUser) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 6,
      children: [
        Text(widget.user.name, style: AppTextStyles.primaryColorTitleStyle),
        DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.primaryColor.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Text(
              '5.9M likes • 17M followers',
              style: TextStyle(fontSize: 14, color: AppColors.black),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFeedPosts() {
    return Column(
      children: [
        BlocBuilder<FetchUserPostsCubit, FetchUserPostsState>(
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox.shrink(),
              loading: () => const Center(child: CircularProgressIndicator()),
              empty: () => const Text('No post yet!', style: TextStyle(color: Colors.grey)),
              error: (message) => Center(child: Text(message)),
              loaded: (posts) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: posts.length,
                    itemBuilder: (context, index) {
                      final post = posts[index];
                      return Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              context.pushNamed(PostDetailsPage.route, extra: post);
                            },
                            child: PostCard(post: post, mediaItems: const []),
                          ),
                          //TODO modify post actions
                          PostActions(postId: post.id),
                        ],
                      );
                    },
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }

  Padding _contentCreatorProfileSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Profile", style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 18)),
              if (isCurentUser)
                ProfileEditBtn(
                  onTap: () {
                    context.pushNamed(
                      ProfileUpdatePage.route,
                      extra: (
                        user: widget.user,
                        individual: null,
                        business: null,
                        professional: null,
                        contentCreator: widget.contentCreator,
                      ),
                    );
                  },
                ),
            ],
          ),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.gray),
              borderRadius: BorderRadius.circular(10),
            ),
            padding: EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InfoIconText(iconPath: Assets.personSvg, label: widget.contentCreator?.category ?? 'N/A'),
                    const SizedBox(height: 16),
                    InfoIconText(iconPath: Assets.locationSvg, label: widget.contentCreator?.currentAddress ?? 'N/A'),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InfoIconText(
                      iconPath: Assets.dateOfBirthSvg,
                      label: Helpers().formatDate(widget.contentCreator?.foundingDate ?? ''),
                    ),
                    const SizedBox(height: 16),
                    InfoIconText(iconPath: Assets.genderSvg, label: '${widget.contentCreator?.gender ?? 'N/A'}'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _coverAndProfileImage({required bool isCurrentUser}) {
    ImageProvider profileImageProvider;
    if (_mediaFile != null) {
      profileImageProvider = FileImage(_mediaFile!);
    } else if (widget.user.imageUrl.isNotEmpty) {
      profileImageProvider = CachedNetworkImageProvider(widget.user.imageUrl);
    } else {
      profileImageProvider = const AssetImage('assets/images/user.png');
    }

    ImageProvider coverImageProvider;
    if (_mediaFileCover != null) {
      coverImageProvider = FileImage(_mediaFileCover!);
    } else if (widget.user.coverImageUrl != null && widget.user.coverImageUrl!.isNotEmpty) {
      coverImageProvider = CachedNetworkImageProvider(widget.user.coverImageUrl ?? '');
    } else {
      coverImageProvider = const AssetImage('assets/images/mediacontrol.png');
    }

    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              height: 225,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withValues(alpha: 0.33),
                image: DecorationImage(
                  image: coverImageProvider,
                  fit:
                      (_mediaFileCover != null ||
                              (widget.user.coverImageUrl != null && widget.user.coverImageUrl!.isNotEmpty))
                          ? BoxFit.cover
                          : null,
                ),
              ),
            ),
            if (isCurrentUser)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Material(
                  color: Colors.white.withValues(alpha: 0.33),
                  shape: const CircleBorder(),
                  elevation: 2,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => _pickMedia(isCoverImage: true),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Icon(Icons.camera_alt, color: Colors.white, size: 24),
                    ),
                  ),
                ),
              ),
          ],
        ),
        Transform.translate(
          offset: Offset(0, -65),
          child: Stack(
            alignment: Alignment.bottomRight,
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(radius: 65, backgroundImage: profileImageProvider),
              if (isCurrentUser)
                Material(
                  color: Colors.white.withValues(alpha: 0.33),
                  shape: const CircleBorder(),
                  elevation: 2,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => _pickMedia(isCoverImage: false),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Icon(Icons.camera_alt, color: Colors.white, size: 20),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
