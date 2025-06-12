import 'dart:developer';
import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/Profile/application/cubit/profile_cubit.dart';
import 'package:soulee/src/features/Profile/infrastructure/profile_repository.dart';
import 'package:soulee/src/features/Profile/presentation/components/editable_field.dart';
import 'package:soulee/src/features/Profile/presentation/components/editable_info_item.dart';
import 'package:soulee/src/features/Profile/presentation/components/info_icon_text.dart';
import 'package:soulee/src/features/Profile/presentation/components/life_mirror_tab.dart';
import 'package:soulee/src/features/Profile/presentation/components/tab_button.dart';
import 'package:soulee/src/features/Profile/presentation/update_profile_page.dart';
import 'package:soulee/src/features/auth/domain/models/individual_profile.dart';
import 'package:soulee/src/features/auth/domain/models/individual_profile_dto.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';
import 'package:soulee/src/features/feed/presentation/create_post_page.dart';

class ProfilePage extends StatefulWidget {
  ProfilePage({super.key, this.requestedUserUuid = ""});
  String requestedUserUuid;

  String currentUserUuid = "";

  static const String route = 'profile_page';

  static const bool canIncreaseCompatibility = true;
  static const String increaseCompatibility =
      canIncreaseCompatibility ? 'Increase Compatibility' : 'Can\'t Increase Compatibility';

  static const bool canSendCustomKnotRequest = false;
  static const String sendCustomKnotRequest =
      canSendCustomKnotRequest ? 'Send Custom Knot Request' : 'Can\'t Send Custom Knot Request';

  static final String furParentLabel = 'Fur Parent';
  static final String genderLabel = 'Male';

  static final String ageLabel = '24';
  static final String dateOfBirthLabel = 'Jan 12';

  static final String insightLabel = '"Everyone is Everyone"';

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final List<String> categories = ['Memories', 'Affiliations', 'Love Languages', 'Life Mirror', 'Thoughts'];
  int selectedCategory = 0;

  final Map<String, List<String>> categoryImages = {
    'Memories': [
      'assets/images/movie1.png',
      'assets/images/movie2.png',
      'assets/images/movie3.png',
      'assets/images/movie4.png',
    ],
    'Affiliations': [
      'assets/images/movie4.png',
      'assets/images/movie3.png',
      'assets/images/movie2.png',
      'assets/images/movie1.png',
    ],
    'Love Languages': [
      'assets/images/movie2.png',
      'assets/images/movie1.png',
      'assets/images/movie4.png',
      'assets/images/movie3.png',
    ],
    'Life Mirror': [
      'assets/images/movie1.png',
      'assets/images/movie4.png',
      'assets/images/movie2.png',
      'assets/images/movie3.png',
    ],
    'Thoughts': [
      'assets/images/movie1.png',
      'assets/images/movie2.png',
      'assets/images/movie3.png',
      'assets/images/movie4.png',
    ],
  };

  List<String> get allCategoryImages {
    return categoryImages.values.expand((list) => list).toList();
  }

  File? _imageFile;
  File? _selectedProfilePicture;

  final ImagePicker _picker = ImagePicker();

  late final List<EditableField> fields;

  bool _fieldsInitialized = false;

  @override
  void initState() {
    super.initState();

    _fetchCurrentUserData();

    fields = [
      EditableField(iconPath: Assets.nicknameSvg, label: 'Nickname', type: FieldType.text),
      EditableField(
        iconPath: Assets.qualitySvg,
        label: 'Quality',
        type: FieldType.dropdownQuality,
        quality: Quality.good,
      ),
      EditableField(iconPath: Assets.educationSvg, label: 'Education', type: FieldType.text),
      EditableField(iconPath: Assets.subjectSvg, label: 'Subject', type: FieldType.text),
      EditableField(iconPath: Assets.locationSvg, label: 'Hometown', type: FieldType.place),
      EditableField(iconPath: Assets.locationSvg, label: 'Current Location', type: FieldType.place),
      EditableField(
        iconPath: Assets.subjectSvg,
        label: 'Current Status',
        type: FieldType.dropdownStatus,
        status: CurrentStatus.studying,
      ),
    ];
  }

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
        context.read<ProfileCubit>().markAsEdited(true);
      });
    }
  }

  Future<void> _pickProfileImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _selectedProfilePicture = File(pickedFile.path);
      });
    }
  }

  void _fetchCurrentUserData() async {
    final _currentUserData = await AuthRepository().getCurrentUserData();
    widget.currentUserUuid = _currentUserData?.uuid ?? "";
  }

  @override
  Widget build(BuildContext context) {
    final String selectedCategoryName = categories[selectedCategory];
    final List<String> images = categoryImages[selectedCategoryName]!;

    final bool isCurrentUserProfile = widget.currentUserUuid != widget.requestedUserUuid ? true : false;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text("Profile"),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.red),
          onPressed: () => context.pop(),
        ),
        actions: [
          BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, state) {
              return state.maybeMap(
                loaded: (loadedState) {
                  bool isEdited = loadedState.personalInformationEdited;
                  bool hasImage = _imageFile != null;

                  if (isEdited || hasImage) {
                    return TextButton(
                      onPressed: () async {
                        if (hasImage) {
                          await ProfileRepository().updateUserCoverPicture(imagePath: _imageFile!.path);
                        }

                        if (isEdited) {
                          IndividualProfileDto changedFields = IndividualProfileDto(
                            nickname: fields[0].value,
                            quality: fields[1].quality,
                            collegeName: fields[2].value,
                            subject: fields[3].value,
                            hometown: fields[4].value,
                            currentAddress: fields[5].value,
                            currentStatus: fields[6].status,
                          );

                          if (changedFields != null) {
                            await ProfileRepository().updateUserProfile(changedFields);
                            context.read<ProfileCubit>().markAsEdited(false);
                          }
                          setState(() {
                            _fieldsInitialized = false;
                            _imageFile = null;
                          });
                        }
                      },
                      child: const Text("Update"),
                    );
                  }

                  return const SizedBox.shrink();
                },
                orElse: () => const SizedBox.shrink(),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              Stack(
                clipBehavior: Clip.none,
                children: [
                  // Cover photo
                  BlocBuilder<ProfileCubit, ProfileState>(
                    builder: (context, state) {
                      return state.map(
                        loading:
                            (_) =>
                                const SizedBox(height: 180, child: Center(child: CircularProgressIndicator.adaptive())),
                        loaded: (value) {
                          final user = value.user;
                          final imageProvider =
                              _imageFile != null
                                  ? FileImage(_imageFile!)
                                  : (user.coverImageUrl != null && user.coverImageUrl!.isNotEmpty
                                      ? NetworkImage(user.coverImageUrl!) as ImageProvider
                                      : const AssetImage(Assets.coverPlaceHolder));

                          return Container(
                            height: 180,
                            width: double.infinity,
                            decoration: BoxDecoration(image: DecorationImage(image: imageProvider, fit: BoxFit.cover)),
                          );
                        },
                        error:
                            (_) => Image.asset(
                              Assets.coverPlaceHolder,
                              height: 180,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                      );
                    },
                  ),
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: Material(
                      color: Colors.white,
                      shape: const CircleBorder(),
                      elevation: 2,
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: _pickImage,
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Icon(Icons.camera_alt, color: AppColors.primaryColor, size: 20),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -80,
                    left: 0,
                    right: 0,
                    child: Column(
                      children: [
                        SizedBox(
                          width: 120,
                          height: 120,
                          child: Stack(
                            children: [
                              BlocBuilder<ProfileCubit, ProfileState>(
                                builder: (context, state) {
                                  Widget content = state.map(
                                    loading: (_) => const Center(child: CircularProgressIndicator.adaptive()),
                                    loaded: (value) {
                                      return CircleAvatar(
                                        radius: 60,
                                        backgroundColor: Colors.white,
                                        child: CircleAvatar(
                                          radius: 57,
                                          backgroundImage:
                                              _selectedProfilePicture != null
                                                  ? FileImage(_selectedProfilePicture!) as ImageProvider
                                                  : NetworkImage(value.user.imageUrl),
                                        ),
                                      );
                                    },
                                    error: (_) => const CircleAvatar(),
                                  );

                                  return GestureDetector(onTap: _pickProfileImage, child: content);
                                },
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Material(
                                  color: Colors.transparent,
                                  shape: const CircleBorder(),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(100),
                                    onTap: _pickProfileImage,
                                    child: Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: AppColors.primaryColor,
                                        shape: BoxShape.circle,
                                        boxShadow: const [
                                          BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2)),
                                        ],
                                      ),
                                      child: const Icon(Icons.camera_alt, color: Colors.white, size: 24),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 100),
              Center(
                child: BlocBuilder<ProfileCubit, ProfileState>(
                  builder: (context, state) {
                    return state.map(
                      loading: (_) {
                        return CircularProgressIndicator.adaptive();
                      },
                      loaded: (value) {
                        return Column(
                          children: [
                            Text(value.user.name, style: AppTextStyles.primaryColorTitleStyle),
                            isCurrentUserProfile
                                ? Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 20),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      tabButton(
                                        ProfilePage.increaseCompatibility,
                                        isActive: ProfilePage.canIncreaseCompatibility,
                                        onTap: () {},
                                      ),
                                      const SizedBox(height: 20),
                                      tabButton(
                                        ProfilePage.sendCustomKnotRequest,
                                        isActive: ProfilePage.canSendCustomKnotRequest,
                                        onTap: () {},
                                      ),
                                    ],
                                  ),
                                )
                                : SizedBox.shrink(),

                            // Profile section
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Profile",
                                        style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 18),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          context.pushNamed(UpdateProfilePage.route);
                                        },
                                        child: Text("Edit Profile"),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 10),
                                  Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(color: AppColors.gray),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    padding: EdgeInsets.all(20),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            InfoIconText(iconPath: Assets.ageSvg, label: ProfilePage.ageLabel),
                                            const SizedBox(height: 16),
                                            InfoIconText(
                                              iconPath: Assets.dateOfBirthSvg,
                                              label: ProfilePage.dateOfBirthLabel,
                                            ),
                                          ],
                                        ),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            InfoIconText(
                                              iconPath: Assets.furParentSvg,
                                              label: ProfilePage.furParentLabel,
                                            ),
                                            const SizedBox(height: 16),
                                            InfoIconText(iconPath: Assets.genderSvg, label: ProfilePage.genderLabel),
                                          ],
                                        ),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            tabButton(
                                              "POST",
                                              isActive: true,
                                              onTap: () {
                                                context.pushNamed(CreatePostPage.route);
                                              },
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                      error: (e) {
                        return Text(e.e);
                      },
                    );
                  },
                ),
              ),

              // Compatibility section
              const SizedBox(height: 24),
              isCurrentUserProfile
                  ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Compatibility", style: AppTextStyles.switchTitle.copyWith(fontSize: 14)),
                      Text(" •••• ", style: TextStyle(fontSize: 18, color: Colors.indigo)),
                      Text("35%", style: AppTextStyles.switchTitle.copyWith(fontSize: 14)),
                    ],
                  )
                  : SizedBox.shrink(),

              const SizedBox(height: 24),
              // Insight
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Insight", style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 18)),
                    const SizedBox(height: 8),
                    Center(
                      child: Text(
                        ProfilePage.insightLabel,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 26, color: AppColors.primaryColor),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),

              // Personal Information section
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Personal Information", style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 18)),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16.0),
                child: BlocBuilder<ProfileCubit, ProfileState>(
                  builder: (context, state) {
                    return state.map(
                      loading: (_) {
                        return const CircularProgressIndicator.adaptive();
                      },
                      loaded: (value) {
                        // FIX: Populate the field values only once when data is first loaded.
                        if (!_fieldsInitialized && value.individual_profile != null) {
                          fields[0].value = value.individual_profile?.nickname;
                          fields[1].value = value.individual_profile?.quality;
                          fields[2].value = value.individual_profile?.collegeName;
                          fields[3].value = value.individual_profile?.subject;
                          fields[4].value = value.individual_profile?.hometown;
                          fields[5].value = value.individual_profile?.currentAddress;
                          fields[6].value = value.individual_profile?.currentStatus;
                          _fieldsInitialized = true;
                        }

                        return LayoutBuilder(
                          builder: (context, constraints) {
                            double itemWidth = (constraints.maxWidth - 32) / 2;

                            return Wrap(
                              spacing: 16,
                              runSpacing: 16,
                              children:
                                  fields.map((field) {
                                    return SizedBox(
                                      width: itemWidth,
                                      child: EditableInfoItem(
                                        field: field,
                                        onTextChanged: (newValue) {
                                          setState(() => field.value = newValue);
                                          context.read<ProfileCubit>().markAsEdited(true);
                                        },
                                        onQualityChanged: (newQuality) {
                                          setState(() {
                                            field.quality = newQuality;
                                            field.value = newQuality.toString();
                                          });
                                          context.read<ProfileCubit>().markAsEdited(true);
                                        },
                                        onStatusChanged: (newStatus) {
                                          setState(() {
                                            field.status = newStatus;
                                            field.value = newStatus.toString();
                                          });
                                          context.read<ProfileCubit>().markAsEdited(true);
                                        },
                                        onPlaceChanged: (newPlace) {
                                          setState(() => field.value = newPlace.toString());
                                          context.read<ProfileCubit>().markAsEdited(true);
                                        },
                                      ),
                                    );
                                  }).toList(),
                            );
                          },
                        );
                      },
                      error: (e) {
                        return Text(e.e);
                      },
                    );
                  },
                ),
              ),

              Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: _buildCategoryTabs()),

              LifeMirrorTab(selectedCategoryName: selectedCategoryName, images: images),
              // Feed
              // Padding(
              //   padding: const EdgeInsets.symmetric(horizontal: 16),
              //   child: Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       Text("Feed", style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 18)),
              //       const SizedBox(height: 8),
              //       MasonryGridView.count(
              //         shrinkWrap: true,
              //         physics: const NeverScrollableScrollPhysics(),
              //         crossAxisCount: 2,
              //         mainAxisSpacing: 8,
              //         crossAxisSpacing: 8,
              //         itemCount: allCategoryImages.length,
              //         itemBuilder: (context, index) {
              //           final imagePath = allCategoryImages[index];
              //           final height = 250.0 + (index % 5) * 50.0;

              //           return ClipRRect(
              //             borderRadius: BorderRadius.circular(12),
              //             child: Container(
              //               height: height,
              //               decoration: BoxDecoration(
              //                 image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
              //               ),
              //             ),
              //           );
              //         },
              //       ),
              //     ],
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return SingleChildScrollView(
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
    );
  }
}
