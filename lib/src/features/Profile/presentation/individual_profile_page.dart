import 'dart:developer';
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:soulee/src/core/helpers/helpers.dart';
import 'package:soulee/src/core/helpers/hive_helper.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_snackbar.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/Profile/application/profile_cubit/profile_cubit.dart';
import 'package:soulee/src/features/Profile/presentation/component/info_icon_text.dart';
import 'package:soulee/src/features/Profile/presentation/component/tab_button.dart';
import 'package:soulee/src/features/auth/domain/models/business_profile.dart';
import 'package:soulee/src/features/auth/domain/models/content_creator_profile.dart';
import 'package:soulee/src/features/auth/domain/models/individual_profile.dart';
import 'package:soulee/src/features/auth/domain/models/professional_profile.dart';
import 'package:soulee/src/features/auth/presentation/components/app_app_bar.dart';
import 'package:soulee/src/features/feed/application/fetch_user_post_cubit/fetch_user_post_cubit.dart';
import 'package:soulee/src/features/feed/presentation/components/post_actions.dart';
import 'package:soulee/src/features/feed/presentation/components/post_card.dart';

class IndividualProfilePage extends StatefulWidget {
  static const String route = 'individual_profile_page';
  const IndividualProfilePage({
    super.key,
    required this.user,
    this.individual,
    this.business,
    this.professinal,
    this.contentCreator,
  });

  final Userx user;
  final IndividualProfile? individual;
  final BusinessProfile? business;
  final ProfessionalProfile? professinal;
  final ContentCreatorProfile? contentCreator;

  @override
  State<IndividualProfilePage> createState() => _IndividualProfilePageState();
}

class _IndividualProfilePageState extends State<IndividualProfilePage> {
  final List<String> categories = ['Memories', 'Affiliations', 'Love Languages', 'Life Mirror', 'Thoughts'];
  int selectedCategory = 0;
  bool isCurentUser = false;
  bool isIndividual = true;
  _checkCurentUser() async {
    String? currentUserId = await HiveHelper.getCurrentUserId();
    isCurentUser = widget.user.uuid == currentUserId;
    isIndividual = widget.user.userType == UserType.individual;
    log(currentUserId.toString());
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
    if (isCurentUser) context.read<FetchUserPostsCubit>().fetchPosts(widget.user.uuid);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBar(title: 'Profile'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _coverAndProfileImage(isIndividual: isIndividual, isCurrentUser: isCurentUser),
            Transform.translate(
              offset: Offset(0, isIndividual ? -50 : -110),
              child: Column(
                spacing: 12,
                children: [
                  Visibility(
                    visible: isIndividual,
                    child: _individualUserOverview(),
                    replacement: _otherUsersOverview(isCurentUser),
                  ),
                  if (!isCurentUser && isIndividual) _knotRequest(),
                  _userProfileSection(),
                  //usertypes profile section
                  if (isIndividual) ...[
                    if (!isCurentUser) _compatibilitySection(),
                    _insightSection(),
                    SizedBox(height: 8),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: _userExtraInfo()),
                    SizedBox(height: 8),
                    _bottomTabSection(),
                  ],
                  // LifeMirrorTab(selectedCategoryName: selectedCategoryName, images: images),
                  SizedBox(height: 16),
                  if (isCurentUser) _buildFeedPosts(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _individualUserOverview() {
    return Column(children: [Text(widget.user.name, style: AppTextStyles.primaryColorTitleStyle)]);
  }

  Widget _otherUsersOverview(bool isCurrentUser) {
    return Padding(
      padding: EdgeInsets.only(left: MediaQuery.sizeOf(context).width * 0.4, right: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 6,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Expanded(child: Text(widget.user.name, style: AppTextStyles.primaryColorTitleStyle)),
              if (!isCurrentUser)
                OutlinedButton(
                  onPressed: () {
                    // Follow logic
                  },
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    side: BorderSide(color: AppColors.primaryColor),
                    backgroundColor: AppColors.primaryColor.withAlpha(50),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  ),
                  child: Text('Follow', style: TextStyle(color: AppColors.primaryColor, fontWeight: FontWeight.w500)),
                ),
            ],
          ),
          Text(
            '5.9M likes • 17M followers',
            style: TextStyle(fontSize: 14, color: AppColors.black),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildFeedPosts() {
    return Column(
      children: [
        if (isIndividual) Text('FEED', style: AppTextStyles.primaryColorTitleStyle),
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

  bool _hasPersonalInformation() {
    if (isCurentUser) {
      return true;
    }

    return (widget.individual?.nickname?.isNotEmpty ?? false) ||
        (widget.individual?.collegeName?.isNotEmpty ?? false) ||
        (widget.individual?.currentAddress?.isNotEmpty ?? false) ||
        (widget.individual?.subject?.isNotEmpty ?? false);
  }

  Widget _userExtraInfo() {
    switch (widget.user.userType) {
      case UserType.individual:
        return !_hasPersonalInformation()
            ? SizedBox()
            : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                Text("Personal Information", style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 18)),
                SizedBox(
                  width: double.infinity,
                  child: Wrap(
                    alignment: WrapAlignment.spaceEvenly,
                    spacing: 45,
                    runSpacing: 12,
                    children:
                        isCurentUser
                            ? [
                              _iconText(label: Assets.nicknameSvg, text: widget.individual?.nickname ?? 'N/A'),
                              // _iconText(label: Assets.genderSvg, text: 'N/A'),
                              _iconText(label: Assets.educationSvg, text: widget.individual?.collegeName ?? 'N/A'),
                              _iconText(label: Assets.locationSvg, text: widget.individual?.currentAddress ?? 'N/A'),
                              _iconText(label: Assets.subjectSvg, text: widget.individual?.subject ?? 'N/A'),
                            ]
                            : [
                              if (widget.individual?.nickname?.isNotEmpty ?? false)
                                _iconText(label: Assets.nicknameSvg, text: widget.individual?.nickname ?? 'N/A'),
                              // if (widget.individual?.nickname?.isNotEmpty ?? false)
                              //   _iconText(label: Assets.genderSvg, text: 'N/A'),
                              if (widget.individual?.collegeName?.isNotEmpty ?? false)
                                _iconText(label: Assets.educationSvg, text: widget.individual?.collegeName ?? 'N/A'),
                              if (widget.individual?.currentAddress?.isNotEmpty ?? false)
                                _iconText(label: Assets.locationSvg, text: widget.individual?.currentAddress ?? 'N/A'),
                              if (widget.individual?.subject?.isNotEmpty ?? false)
                                _iconText(label: Assets.subjectSvg, text: widget.individual?.subject ?? 'N/A'),
                            ],
                  ),
                ),
              ],
            );
      case UserType.business:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4,
          children: [
            Text("Business Profile", style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 18)),
            const SizedBox(height: 4),
            _labelText(label: 'Owner', text: widget.business?.ownerName ?? ''),
            _labelText(label: 'Registratoin No', text: widget.business?.regiNumber ?? ''),
            _labelText(label: 'Current Address', text: widget.business?.currentAddress ?? ''),
          ],
        );
      case UserType.professional:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4,
          children: [
            Text("Professional Profile", style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 18)),
            const SizedBox(height: 4),
            _labelText(label: 'Company', text: widget.professinal?.company ?? ''),
            _labelText(label: 'Designation', text: widget.professinal?.designation ?? ''),
            _labelText(label: 'Industry', text: widget.professinal?.industry ?? ''),
            _labelText(label: 'Professional', text: widget.professinal?.professional ?? ''),
            _labelText(label: 'Availability', text: widget.professinal?.availability ?? ''),
          ],
        );
      case UserType.contentCreator:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4,
          children: [
            Text("Content Creator", style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 18)),
            const SizedBox(height: 4),
            _labelText(label: 'Category', text: widget.contentCreator?.category ?? ''),
            _labelText(label: 'Founding Date', text: widget.contentCreator?.foundingDate ?? ''),
            _labelText(label: 'Owner', text: widget.contentCreator?.ownerName ?? ''),
            _labelText(label: 'Address', text: widget.contentCreator?.currentAddress ?? ''),
            _labelText(label: 'Gender', text: widget.contentCreator?.gender ?? ''),
            _labelText(label: 'Team Size', text: widget.contentCreator?.teamCount.toString() ?? ''),
          ],
        );
    }
  }

  Widget _userProfileSection() {
    switch (widget.user.userType) {
      case UserType.individual:
        return _individualProfileSection(context);
      case UserType.business:
        return _businessProfileSection();
      case UserType.professional:
        return _professionalProfileSection();
      case UserType.contentCreator:
        return _contentCreatorProfileSection();
    }
  }

  Row _labelText({required String label, required String text}) {
    return Row(children: [Text('$label: ', style: TextStyle(color: Colors.black54)), Text(text)]);
  }

  Row _iconText({required String label, required String text}) {
    return Row(mainAxisSize: MainAxisSize.min, spacing: 6, children: [SvgPicture.asset(label), Text(text)]);
  }

  Padding _bottomTabSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(categories.length, (index) {
            final isSelected = selectedCategory == index;
            return Padding(
              padding: const EdgeInsets.only(right: 12),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectedCategory = index;
                  });
                },
                child: Text(
                  categories[index],
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.red : Colors.grey,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Padding _knotRequest() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 10,
        children: [
          // tabButton('Increase Compatibility', isActive: true, onTap: () {}),
          ElevatedButton(
            onPressed: () {
              //TODO
            },
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: const Color(0xFFFF675C),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
            ),
            child:
            // isLoading
            //     ? const SizedBox(
            //       width: 24,
            //       height: 24,
            //       child: CircularProgressIndicator(
            //         strokeWidth: 2,
            //         valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            //       ),
            //     )
            //     :
            Text('Send Custom Knot Request', style: AppTextStyles.buttonText),
          ),
        ],
      ),
    );
  }

  Widget _insightSection() {
    final bool hasInsight = widget.individual?.bio?.isNotEmpty ?? false;

    if (isCurentUser) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                // showModalBottomSheet(
                //   context: context,
                //   isScrollControlled: true,
                //   shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
                //   builder: (context) => UpdateInsightSheet(insight: widget.individual?.bio ?? ''),
                // );
              },
              child: Text("Insight", style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 18)),
            ),
            const SizedBox(height: 8),
            Center(
              child:
                  hasInsight
                      ? Text(
                        widget.individual?.bio ?? '',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 26, color: AppColors.primaryColor),
                      )
                      : InkWell(
                        onTap: () {
                          context.pushNamed(
                            ProfileUpdatePage.route,
                            extra: (
                              user: widget.user,
                              individual: widget.individual,
                              business: widget.business,
                              professional: widget.professinal,
                              contentCreator: widget.contentCreator,
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(10),
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            border: Border.all(width: 1, color: AppColors.primaryColor),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                            child: Text(
                              'Write short bio',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 16, color: AppColors.primaryColor),
                            ),
                          ),
                        ),
                      ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      );
    } else {
      return Visibility(
        visible: hasInsight,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Insight", style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 18)),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  widget.individual?.bio ?? '',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 26, color: AppColors.primaryColor),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      );
    }
  }

  Row _compatibilitySection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Compatibility", style: AppTextStyles.switchTitle.copyWith(fontSize: 14)),
        Text(" •••• ", style: TextStyle(fontSize: 18, color: Colors.indigo)),
        Text("35%", style: AppTextStyles.switchTitle.copyWith(fontSize: 14)),
      ],
    );
  }

  Padding _individualProfileSection(BuildContext context) {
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
                TextButton(
                  onPressed: () {
                    context.pushNamed(
                      ProfileUpdatePage.route,
                      extra: (
                        user: widget.user,
                        individual: widget.individual,
                        business: widget.business,
                        professional: widget.professinal,
                        contentCreator: widget.contentCreator,
                      ),
                    );
                  },
                  child: Row(
                    spacing: 8,
                    children: [
                      Text('Edit', style: TextStyle(color: Colors.black, fontSize: 14)),
                      SvgPicture.asset('assets/icons/profile_edit.svg', height: 14),
                    ],
                  ),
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
                    InfoIconText(
                      iconPath: Assets.ageSvg,
                      label: Helpers().calculateAge(widget.individual?.dob ?? '').toString(),
                    ),
                    const SizedBox(height: 16),
                    InfoIconText(
                      iconPath: Assets.dateOfBirthSvg,
                      label:
                          (widget.individual?.dob.isNotEmpty ?? false)
                              ? Helpers().formatDate(widget.individual?.dob ?? '')
                              : 'N/A',
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InfoIconText(iconPath: Assets.furParentSvg, label: 'N/A'),
                    const SizedBox(height: 16),
                    InfoIconText(iconPath: Assets.genderSvg, label: '${widget.individual?.gender ?? 'N/A'}'),
                  ],
                ),
                if (isCurentUser)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      tabButton(
                        "POST",
                        isActive: true,
                        onTap: () {
                          context.pushNamed(CreatePostPage.route);
                        },
                      ),
                      const SizedBox(height: 6),
                      tabButton(
                        "Moment",
                        isActive: false,
                        onTap: () {
                          AppSnackbar.show(context, message: 'Comming soon!', backgroundColor: Colors.amber);
                        },
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Padding _businessProfileSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Profile", style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 18)),
              // TextButton(
              //   onPressed: () {
              //     context.pushNamed(UpdateProfilePage.route);
              //   },
              //   child: Row(
              //     spacing: 8,
              //     children: [
              //       Text('Edit', style: TextStyle(color: Colors.black, fontSize: 14)),
              //       SvgPicture.asset('assets/icons/profile_edit.svg', height: 14),
              //     ],
              //   ),
              // ),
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
                    InfoIconText(iconPath: Assets.personSvg, label: widget.business?.ownerName ?? 'N/A'),
                    const SizedBox(height: 16),
                    InfoIconText(iconPath: Assets.locationSvg, label: widget.business?.currentAddress ?? 'N/A'),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InfoIconText(iconPath: Assets.businessIdSvg, label: widget.business?.regiNumber ?? 'N/A'),
                    const SizedBox(height: 16),
                    InfoIconText(iconPath: Assets.emailEnvelopeSvg, label: widget.user.email),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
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
              Text("Profile", style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 18)),
              // TextButton(
              //   onPressed: () {
              //     context.pushNamed(UpdateProfilePage.route);
              //   },
              //   child: Row(
              //     spacing: 8,
              //     children: [
              //       Text('Edit', style: TextStyle(color: Colors.black, fontSize: 14)),
              //       SvgPicture.asset('assets/icons/profile_edit.svg', height: 14),
              //     ],
              //   ),
              // ),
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
                    InfoIconText(iconPath: Assets.personSvg, label: widget.professinal?.professional ?? 'N/A'),
                    const SizedBox(height: 16),
                    InfoIconText(iconPath: Assets.locationSvg, label: widget.professinal?.industry ?? 'N/A'),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InfoIconText(iconPath: Assets.businessIdSvg, label: widget.professinal?.designation ?? 'N/A'),
                    const SizedBox(height: 16),
                    InfoIconText(iconPath: Assets.emailEnvelopeSvg, label: widget.user.email),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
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
              // TextButton(
              //   onPressed: () {
              //     context.pushNamed(UpdateProfilePage.route);
              //   },
              //   child: Row(
              //     spacing: 8,
              //     children: [
              //       Text('Edit', style: TextStyle(color: Colors.black, fontSize: 14)),
              //       SvgPicture.asset('assets/icons/profile_edit.svg', height: 14),
              //     ],
              //   ),
              // ),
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

  Widget _coverAndProfileImage({required bool isIndividual, required bool isCurrentUser}) {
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
          offset: Offset(isIndividual ? 0 : -125, -65),
          child: Hero(
            tag: widget.user.uuid,
            child: Padding(
              padding: EdgeInsets.only(left: isIndividual ? 0 : 28.0),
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
              // child: ProfilePicBlob(profilePicUrl: widget.user.imageUrl),
            ),
          ),
        ),
      ],
    );
  }
}

class UpdateInsightSheet extends StatefulWidget {
  final String insight;

  const UpdateInsightSheet({super.key, required this.insight});

  @override
  State<UpdateInsightSheet> createState() => _UpdateInsightSheetState();
}

class _UpdateInsightSheetState extends State<UpdateInsightSheet> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.insight);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _updateInsight() {
    final updatedText = _controller.text.trim();
    if (updatedText.isNotEmpty) {
      // e.g., InsightRepository.updateInsight(widget.insight.id, updatedText);
      Navigator.pop(context); // Close the sheet
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 16, right: 16, top: 24, bottom: MediaQuery.of(context).viewInsets.bottom + 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Update Insight', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            decoration: InputDecoration(labelText: 'Your insight', border: OutlineInputBorder()),
            maxLines: 4,
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: _updateInsight, child: Text('Save Changes')),
        ],
      ),
    );
  }
}
