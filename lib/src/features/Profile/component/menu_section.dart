import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_snackbar.dart';
import 'package:soulee/src/features/NavPage/controller/nav_page_controller.dart';
import 'package:soulee/src/features/Profile/application/cubit/logout_cubit.dart';
import 'package:soulee/src/features/Profile/application/cubit/profile_cubit.dart';

class MenuSection extends StatelessWidget {
  const MenuSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<LogoutCubit, LogoutState>(
      listener: (context, state) {
        // Show a loading dialog when logging out
        if (state is LogoutLoading) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => const Center(child: CircularProgressIndicator()),
          );
        }
        // If success, pop the loading dialog and navigate
        if (state is LogoutSuccess) {
          context.pop();

          if (Get.isRegistered<NavPageController>()) {
            final navPageController = Get.find<NavPageController>();
            navPageController.pageIndex.value = 0;
          }
          context.goNamed(GetStarted.route);
        }
        // If failure, pop the dialog and show an error message
        if (state is LogoutFailure) {
          context.pop();
          AppSnackbar.show(context, message: 'Logout Failed: ${state.error}');
        }
      },
      child: Column(
        children: [
          _menuTile(context, label: 'Profile', svg: 'assets/icons/profile.svg'),
          _menuTile(context, label: 'Settings', svg: 'assets/icons/settings.svg'),
          _menuTile(context, label: 'Privacy', svg: 'assets/icons/privacy.svg'),
          _menuTile(context, label: 'Support', svg: 'assets/icons/support.svg'),
          _menuTile(context, label: 'Logout', svg: 'assets/icons/logout.svg', isLogout: true),
        ],
      ),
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
          context.pushNamed(ProfilePage.route);
        }

        if (label == 'Settings') {
          // Get.to(() => const SettingsPage());
          // Navigator.push(context, MaterialPageRoute(builder: (context) => NotificationPage()));
        }

        if (label == 'Privacy') {
          // Get.to(() => const PrivacySettingsPage());
        }

        if (label == 'Support') {
          // Get.to(() => const SupportPage());
        }

        if (label == 'Logout') {
          context.read<LogoutCubit>().signOut();
        }
      },
    );
  }
}
