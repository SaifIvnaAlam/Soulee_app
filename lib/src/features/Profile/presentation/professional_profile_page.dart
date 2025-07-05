import 'dart:developer';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/helpers/hive_helper.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/Profile/presentation/component/info_icon_text.dart';
import 'package:soulee/src/features/Profile/presentation/component/profile_and_cover_image.dart';
import 'package:soulee/src/features/Profile/presentation/component/profile_edit_btn.dart';
import 'package:soulee/src/features/auth/domain/models/professional_profile_model.dart';
import 'package:soulee/src/features/auth/presentation/components/app_app_bar.dart';
import 'package:soulee/src/features/feed/application/fetch_user_post_cubit/fetch_user_post_cubit.dart';
import 'package:soulee/src/features/feed/presentation/components/post_actions.dart';
import 'package:soulee/src/features/feed/presentation/components/post_card.dart';

class ProfessionalProfilePage extends StatefulWidget {
  static const String route = 'professional_profile_page';
  const ProfessionalProfilePage({super.key, required this.user, this.professinal});

  final Userx user;
  final ProfessionalProfileModel? professinal;

  @override
  State<ProfessionalProfilePage> createState() => _ProfessionalProfilePageState();
}

class _ProfessionalProfilePageState extends State<ProfessionalProfilePage> {
  int selectedCategory = 0;
  bool isCurentUser = false;
  _checkCurentUser() async {
    String? currentUserId = await HiveHelper.getCurrentUserId();
    isCurentUser = widget.user.uuid == currentUserId;
    setState(() {});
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
    bool isAllFieldsNotEmpty =
        ((widget.professinal?.professional.isNotEmpty ?? false) ||
            (widget.professinal?.industry.isNotEmpty ?? false) ||
            (widget.professinal?.designation.isNotEmpty ?? false) ||
            (widget.user.email.isNotEmpty));

    return Scaffold(
      appBar: AppAppBar(title: 'Profile'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                ProfileAndCoverImage(
                  profileImage: widget.user.imageUrl,
                  coverImage: widget.user.coverImageUrl ?? '',
                  isCurrentUser: isCurentUser,
                  isCenterImage: true,
                  isFemale: false,
                ),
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
                      isCurentUser ? 'Job Post' : 'Follow',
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
                  if (isAllFieldsNotEmpty) _professionalProfileSection(),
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
              style: TextStyle(fontSize: 14.sp, color: AppColors.black),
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
                              context.pushNamed(PostDetailsPage.route, pathParameters: {'id': post.id}, extra: post);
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

  Padding _professionalProfileSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Profile", style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 18.sp)),
              if (isCurentUser)
                ProfileEditBtn(
                  onTap: () {
                    context.pushNamed(
                      ProfileUpdatePage.route,
                      extra: (
                        user: widget.user,
                        individual: null,
                        business: null,
                        professional: widget.professinal,
                        contentCreator: null,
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
            child: Wrap(
              spacing: 50,
              runSpacing: 16,
              children: [
                if (widget.professinal?.professional.isNotEmpty ?? false)
                  InfoIconText(iconPath: Assets.personSvg, label: widget.professinal?.professional ?? 'N/A'),
                if (widget.professinal?.industry.isNotEmpty ?? false)
                  InfoIconText(iconPath: Assets.locationSvg, label: widget.professinal?.industry ?? 'N/A'),
                if (widget.professinal?.designation.isNotEmpty ?? false)
                  InfoIconText(iconPath: Assets.businessIdSvg, label: widget.professinal?.designation ?? 'N/A'),
                if (widget.user.email.isNotEmpty)
                  InfoIconText(iconPath: Assets.emailEnvelopeSvg, label: widget.user.email),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
