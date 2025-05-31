import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/Profile/application/cubit/profile_cubit.dart';
import 'package:soulee/src/features/Profile/privacy_setting_page.dart';
import 'package:soulee/src/features/Profile/presentation/profile_page.dart';
import 'package:soulee/src/features/Profile/setting_page.dart';
import 'package:soulee/src/features/Profile/support_page.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<ProfileCubit>().getUserInfo();
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              // User Avatar and Name
              BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  return state.map(
                    loading:
                        (value) =>
                            Center(child: CircularProgressIndicator.adaptive()),
                    loaded: (value) {
                      return Row(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundImage: CachedNetworkImageProvider(
                              value.user.imageUrl,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            value.user.name,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 18,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                              height: 1.20,
                              color: Color(0xFFFF675C),
                            ),
                          ),
                        ],
                      );
                    },
                    error: (value) {
                      return Center(child: Text(value.e));
                    },
                  );
                },
              ),

              const SizedBox(height: 20),

              const Text(
                "My Status",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  height: 1.20,
                ),
              ),
              const SizedBox(height: 10),

              // Shortcut Chips
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _statusChip('Away 😊'),
                  _statusChip('At Work 💻'),
                  _statusChip('Game 🎮'),
                  _statusChip('Busy ❌', isSelected: true),
                ],
              ),
              const SizedBox(height: 32),
              _menuTile(
                context,
                label: 'Profile',
                svg: 'assets/icons/profile.svg',
              ),
              _menuTile(
                context,
                label: 'Settings',
                svg: 'assets/icons/settings.svg',
              ),
              _menuTile(
                context,
                label: 'Privacy',
                svg: 'assets/icons/privacy.svg',
              ),
              _menuTile(
                context,
                label: 'Support',
                svg: 'assets/icons/support.svg',
              ),
              _menuTile(
                context,
                label: 'Logout',
                svg: 'assets/icons/logout.svg',
                isLogout: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statusChip(String label, {bool isSelected = false}) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withValues(
          alpha: isSelected ? 0.85 : 0.2,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontWeight: FontWeight.w500,
            fontFamily: 'Poppins',
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _menuTile(
    BuildContext context, {
    required String svg,
    required String label,
    bool isLogout = false,
  }) {
    return ListTile(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      leading: SvgPicture.asset(svg),
      title: Text(
        label,
        style: TextStyle(
          color: isLogout ? AppColors.primaryColor : Colors.black,
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w400,
          fontSize: 16,
        ),
      ),
      onTap: () {
        if (label == 'Profile') {
          context.pushNamed(ProfilePage.route);
        }

        if (label == 'Settings') {
          Get.to(() => const SettingsPage());
        }

        if (label == 'Privacy') {
          Get.to(() => const PrivacySettingsPage());
        }

        if (label == 'Support') {
          Get.to(() => const SupportPage());
        }

        if (label == 'Logout') {
          //TODO navigate after success logout
          AuthRepository().signOut();
          context.go('/');
        }
      },
    );
  }
}
