import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/Profile/application/cubit/profile_cubit.dart';
import 'package:soulee/src/features/Profile/component/menu_section.dart';
import 'package:soulee/src/features/Profile/component/my_status_section.dart';
import 'package:soulee/src/features/Profile/privacy_setting_page.dart';
import 'package:soulee/src/features/Profile/presentation/profile_page.dart';
import 'package:soulee/src/features/Profile/setting_page.dart';
import 'package:soulee/src/features/Profile/support_page.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  static const List<UserStatus> userStatusList = [
    UserStatus.away,
    UserStatus.work,
    UserStatus.game,
    UserStatus.busy,
  ];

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

              const SizedBox(height: 26),
              MyStatusSection(),
              const SizedBox(height: 26),
              MenuSection(),
            ],
          ),
        ),
      ),
    );
  }
}
