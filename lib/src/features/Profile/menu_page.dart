import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/Profile/application/profile_cubit/profile_cubit.dart';
import 'package:soulee/src/features/Profile/application/logout_cubit.dart';
import 'package:soulee/src/features/Profile/component/menu_section.dart';
import 'package:soulee/src/features/Profile/component/my_status_section.dart';
import 'package:soulee/src/features/Profile/presentation/business_profile_page.dart';
import 'package:soulee/src/features/Profile/presentation/content_creator_profile_page.dart';
import 'package:soulee/src/features/Profile/presentation/individual_profile_page.dart';
import 'package:soulee/src/features/Profile/presentation/professional_profile_page.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProfileOverview(),
              const SizedBox(height: 26),
              MyStatusSection(),
              const SizedBox(height: 26),
              BlocProvider(create: (context) => LogoutCubit(AuthRepository()), child: MenuSection()),
            ],
          ),
        ),
      ),
    );
  }

  BlocBuilder<ProfileCubit, ProfileState> _buildProfileOverview() {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        return state.map(
          loading: (value) => Center(child: CircularProgressIndicator.adaptive()),
          loaded: (value) {
            return InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () {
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
              child: Padding(
                padding: const EdgeInsets.all(6.0),
                child: Row(
                  spacing: 12,
                  children: [
                    NetworkCircleAvatar(imageUrl: value.user.imageUrl),
                    Expanded(
                      child: Text(
                        value.user.name,
                        style: TextStyle(
                          fontSize: 18,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          height: 1.20,
                          color: Color(0xFFFF675C),
                        ),
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios, size: 18, color: AppColors.primaryColor),
                  ],
                ),
              ),
            );
          },
          error: (value) {
            return Center(child: Text(value.e));
          },
        );
      },
    );
  }
}





class NetworkCircleAvatar extends StatelessWidget {
  final String imageUrl;
  final double radius;
  static const _placeholderPath = 'assets/icons/boy_placeholder.png';

  const NetworkCircleAvatar({Key? key, required this.imageUrl, this.radius = 30}) : super(key: key);

  bool get _isValidUrl {
    final trimmed = imageUrl.trim();
    final uri = Uri.tryParse(trimmed);
    return trimmed.isNotEmpty && uri != null && uri.hasScheme && (uri.host.isNotEmpty);
  }

  @override
  Widget build(BuildContext context) {
    if (!_isValidUrl) {
      return CircleAvatar(radius: radius, backgroundImage: const AssetImage(_placeholderPath));
    }

    return ClipOval(
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        width: radius * 2,
        height: radius * 2,
        fit: BoxFit.cover,
        placeholder: (_, __) => Image.asset(_placeholderPath, width: radius * 2, height: radius * 2, fit: BoxFit.cover),
        errorWidget:
            (_, __, ___) => Image.asset(_placeholderPath, width: radius * 2, height: radius * 2, fit: BoxFit.cover),
      ),
    );
  }
}
