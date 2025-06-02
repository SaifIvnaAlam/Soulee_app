import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/Profile/application/cubit/profile_cubit.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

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

  static final String nicknameLabel = 'ARU';
  static final String locationLabel = 'UTTARA, DHAKA';
  static final String qualityLabel = 'PERSEVERANCE';
  static final String educationLabel = 'AUST';
  static final String subjectLabel = 'CSE';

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

  bool togglePublicProfile = true;

  @override
  Widget build(BuildContext context) {
    final String selectedCategoryName = categories[selectedCategory];
    final List<String> images = categoryImages[selectedCategoryName]!;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.red),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              Stack(
                clipBehavior: Clip.none,
                children: [
                  // Cover photo
                  Container(
                    height: 180,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      image: DecorationImage(image: AssetImage('assets/images/banner.png'), fit: BoxFit.cover),
                    ),
                  ),
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 2)),
                        ],
                      ),
                      child: Icon(Icons.camera_alt, color: AppColors.primaryColor, size: 20),
                    ),
                  ),
                  Positioned(
                    bottom: -80,
                    left: 0,
                    right: 0,
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            BlocBuilder<ProfileCubit, ProfileState>(
                              builder: (context, state) {
                                return state.map(
                                  loading: (value) => CircularProgressIndicator.adaptive(),
                                  loaded: (value) {
                                    return CircleAvatar(
                                      radius: 60,
                                      backgroundColor: Colors.white,
                                      child: CircleAvatar(
                                        radius: 57,
                                        backgroundImage: NetworkImage(value.user.imageUrl),
                                      ),
                                    );
                                  },
                                  error: (value) {
                                    return CircleAvatar();
                                  },
                                );
                              },
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(color: AppColors.primaryColor, shape: BoxShape.circle),
                                child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                              ),
                            ),
                          ],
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

                            // Increase compatibility and send custom knot request buttons
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  _tabButton(
                                    ProfilePage.increaseCompatibility,
                                    isActive: ProfilePage.canIncreaseCompatibility,
                                    onTap: () {},
                                  ),
                                  const SizedBox(height: 20),
                                  _tabButton(
                                    ProfilePage.sendCustomKnotRequest,
                                    isActive: ProfilePage.canSendCustomKnotRequest,
                                    onTap: () {},
                                  ),
                                ],
                              ),
                            ),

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
                                      Row(
                                        children: [
                                          Text(
                                            "Public Profile",
                                            style: AppTextStyles.switchTitle.copyWith(
                                              fontSize: 16,
                                              color: Colors.black,
                                            ),
                                          ),
                                          const SizedBox(width: 5),
                                          Switch(
                                            value: togglePublicProfile,
                                            activeColor: AppColors.primaryColor,
                                            thumbColor: WidgetStateProperty.resolveWith<Color>((
                                              Set<WidgetState> states,
                                            ) {
                                              if (states.contains(WidgetState.disabled)) {
                                                return AppColors.primaryColor;
                                              }
                                              return Colors.white;
                                            }),
                                            inactiveThumbColor: AppColors.primaryColor,
                                            onChanged: (bool value) {
                                              setState(() {
                                                togglePublicProfile = value;
                                                print(togglePublicProfile);
                                              });
                                            },
                                          ),
                                        ],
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
                                          children: [_tabButton("POST", isActive: true, onTap: () {})],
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
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Compatibility", style: AppTextStyles.switchTitle.copyWith(fontSize: 14)),
                  Text(" •••• ", style: TextStyle(fontSize: 18, color: Colors.indigo)),
                  Text("35%", style: AppTextStyles.switchTitle.copyWith(fontSize: 14)),
                ],
              ),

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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: InfoIconText(iconPath: Assets.nicknameSvg, label: ProfilePage.nicknameLabel)),
                        SizedBox(width: 16),
                        Expanded(child: InfoIconText(iconPath: Assets.qualitySvg, label: ProfilePage.qualityLabel)),
                        SizedBox(width: 16),
                        Expanded(child: InfoIconText(iconPath: Assets.educationSvg, label: ProfilePage.educationLabel)),
                      ],
                    ),
                    SizedBox(height: 16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: InfoIconText(iconPath: Assets.locationSvg, label: ProfilePage.locationLabel)),
                        SizedBox(width: 16),
                        Expanded(child: InfoIconText(iconPath: Assets.subjectSvg, label: ProfilePage.subjectLabel)),
                        SizedBox(width: 16),
                        Expanded(child: Container()),
                      ],
                    ),
                  ],
                ),
              ),

              Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: _buildCategoryTabs()),

              ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.all(16),
                children: [
                  SizedBox(
                    height: 220,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: images.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: AspectRatio(aspectRatio: 0.7, child: Image.asset(images[index], fit: BoxFit.cover)),
                        );
                      },
                    ),
                  ),
                ],
              ),

              // Feed
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Feed", style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 18)),
                    const SizedBox(height: 8),
                    MasonryGridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      itemCount: allCategoryImages.length,
                      itemBuilder: (context, index) {
                        final imagePath = allCategoryImages[index];
                        final height = 250.0 + (index % 5) * 50.0;

                        return ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            height: height,
                            decoration: BoxDecoration(
                              image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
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

class InfoIconText extends StatelessWidget {
  final String iconPath;
  final String label;

  const InfoIconText({super.key, required this.iconPath, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(
          iconPath,
          height: 14,
          width: 14,
          colorFilter: const ColorFilter.mode(Color(0xFFE93D56), BlendMode.srcIn),
        ),
        const SizedBox(width: 10),
        Text(label, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: Color(0xFFE93D56))),
      ],
    );
  }
}

class AffiliationItem extends StatelessWidget {
  final String title;
  final String imagePath;

  const AffiliationItem({super.key, required this.title, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: Image.asset(imagePath, width: 80, height: 80, fit: BoxFit.cover),
        ),
        const SizedBox(height: 4),
        const Text("WOLF", style: TextStyle(fontSize: 12)),
      ],
    );
  }
}

Widget _tabButton(String label, {required bool isActive, required VoidCallback onTap}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFFF675C) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFFF675C)),
        boxShadow: isActive ? [const BoxShadow(color: Colors.black12, blurRadius: 4)] : [],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: TextStyle(color: isActive ? Colors.white : Colors.black, fontWeight: FontWeight.bold)),
        ],
      ),
    ),
  );
}
