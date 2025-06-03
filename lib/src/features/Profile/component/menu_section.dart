import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/Profile/presentation/update_profile_page.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';
import 'package:soulee/src/sandbox/presentation/sandbox_page.dart';

class MenuSection extends StatelessWidget {
  const MenuSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _menuTile(context, label: 'Profile', svg: 'assets/icons/profile.svg'),
        _menuTile(context, label: 'Settings', svg: 'assets/icons/settings.svg'),
        _menuTile(context, label: 'Privacy', svg: 'assets/icons/privacy.svg'),
        _menuTile(context, label: 'Support', svg: 'assets/icons/support.svg'),
        _menuTile(context, label: 'Logout', svg: 'assets/icons/logout.svg', isLogout: true),
      ],
    );
  }

  Widget _menuTile(BuildContext context, {required String svg, required String label, bool isLogout = false}) {
    return ListTile(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      leading: SvgPicture.asset(svg, height: 34, width: 34),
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
          // context.pushNamed(ProfilePage.route);
          Navigator.push(context, MaterialPageRoute(builder: (context) => UpdateProfilePage()));
        }

        if (label == 'Settings') {
          // Get.to(() => const SettingsPage());
          // Navigator.push(
          //   context,
          //   MaterialPageRoute(builder: (context) => const SandboxPage()),
          // );
        }

        if (label == 'Privacy') {
          // Get.to(() => const PrivacySettingsPage());
        }

        if (label == 'Support') {
          // Get.to(() => const SupportPage());
        }

        if (label == 'Logout') {
          //TODO navigate after success logout
          AuthRepository().signOut();
          context.goNamed(GetStarted.route);
        }
      },
    );
  }
}
