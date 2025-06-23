import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:soulee/l10n/app_localizations.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_snackbar.dart';
import 'package:soulee/src/features/Locale/presentation/locale_change_page.dart';
import 'package:soulee/src/features/Profile/application/logout_cubit.dart';
import 'package:soulee/src/features/Profile/application/profile_cubit/profile_cubit.dart';
import 'package:soulee/src/features/Profile/presentation/business_profile_page.dart';
import 'package:soulee/src/features/Profile/presentation/content_creator_profile_page.dart';
import 'package:soulee/src/features/Profile/presentation/individual_profile_page.dart';
import 'package:soulee/src/features/Profile/presentation/professional_profile_page.dart';

class MenuSection extends StatelessWidget {
  const MenuSection({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return BlocListener<LogoutCubit, LogoutState>(
      listener: (context, state) {
        if (state is LogoutLoading) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => const Center(child: CircularProgressIndicator()),
          );
        }
        if (state is LogoutSuccess) {
          context.pop();
          context.read<NavigationCubit>().reset();
          context.goNamed(GetStarted.route);
        }
        if (state is LogoutFailure) {
          context.pop();
          AppSnackbar.show(context, message: 'Logout Failed: ${state.error}');
        }
      },
      child: Column(
        children: [
          _menuTile(context, label: appLocalizations.profile, svg: 'assets/icons/profile.svg'),
          _menuTile(context, label: appLocalizations.settings, svg: 'assets/icons/settings.svg'),
          _menuTile(context, label: appLocalizations.privacy, svg: 'assets/icons/privacy.svg'),
          _menuTile(context, label: appLocalizations.support, svg: 'assets/icons/support.svg'),
          _menuTile(context, label: appLocalizations.logout, svg: 'assets/icons/logout.svg', isLogout: true),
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
        final appLocalizations = AppLocalizations.of(context)!;

        if (label == appLocalizations.profile) {
          final state = context.read<ProfileCubit>().state;
          state.mapOrNull(
            loading: (_) {
              return Center(child: CircularProgressIndicator.adaptive());
            },
            loaded: (value) {
              switch (value.user.userType) {
                case UserType.individual:
                  context.pushNamed(
                    IndividualProfilePage.route,
                    extra: (
                      user: value.user,
                      individual: value.individualProfile,
                      business: value.businessProfile,
                      professional: value.professionalProfile,
                      contentCreator: value.contentCreatorProfile,
                    ),
                  );
                case UserType.business:
                  context.pushNamed(
                    BusinessProfilePage.route,
                    extra: (user: value.user, business: value.businessProfile),
                  );
                case UserType.contentCreator:
                  context.pushNamed(
                    ContentCreatorProfilePage.route,
                    extra: (user: value.user, contentCreator: value.contentCreatorProfile),
                  );
                case UserType.professional:
                  context.pushNamed(
                    ProfessionalProfilePage.route,
                    extra: (user: value.user, professional: value.professionalProfile),
                  );
              }
            },
            error: (e) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: ${e.e}')));
            },
          );
          return;
        }

        if (label == appLocalizations.settings) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const LocaleChangePage()));
          // Get.to(() => const SettingsPage());
          // Navigator.push(context, MaterialPageRoute(builder: (context) => NotificationPage()));
        }

        if (label == appLocalizations.privacy) {
          // Get.to(() => const PrivacySettingsPage());
        }

        if (label == appLocalizations.support) {
          // Get.to(() => const SupportPage());
        }

        if (label == appLocalizations.logout) {
          context.read<LogoutCubit>().signOut();
        }
      },
    );
  }
}
