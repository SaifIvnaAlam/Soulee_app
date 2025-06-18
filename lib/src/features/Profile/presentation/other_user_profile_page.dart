import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/domain/app_notification.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/services/notification_services.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/Profile/application/cubit/other_user_profile_cubit.dart';
import 'package:soulee/src/features/Profile/presentation/components/info_icon_text.dart';
import 'package:soulee/src/features/Profile/presentation/components/tab_button.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';

class OtherUserProfilePage extends StatefulWidget {
  OtherUserProfilePage({super.key, this.requestedUserUuid = ""});
  final String requestedUserUuid;

  static const String route = 'other_user_profile_page';

  static const bool canIncreaseCompatibility = true;
  static const String increaseCompatibility =
      canIncreaseCompatibility ? 'Increase Compatibility' : 'Can\'t Increase Compatibility';

  static const bool canSendCustomKnotRequest = true;
  static const String sendCustomKnotRequest =
      canSendCustomKnotRequest ? 'Send Custom Knot Request' : 'Can\'t Send Custom Knot Request';

  static const bool canGetKnotReport = true;
  static const String getKnotReport = canGetKnotReport ? 'Get a knot report' : 'Can\'t get a knot report';

  static final String furParentLabel = 'Fur Parent';
  static final String genderLabel = 'Male';

  static final String ageLabel = '24';
  static final String dateOfBirthLabel = 'Jan 12';

  static final String insightLabel = '"Everyone is Everyone"';

  @override
  State<OtherUserProfilePage> createState() => _OtherUserProfilePageState();
}

class _OtherUserProfilePageState extends State<OtherUserProfilePage> {
  final List<String> categories = ['Memories', 'Affiliations', 'Love Languages', 'Life Mirror', 'Thoughts'];
  int selectedCategory = 0;

  @override
  void initState() {
    super.initState();

    context.read<OtherUserProfileCubit>().getOtherUserInfo(widget.requestedUserUuid);
  }

  @override
  Widget build(BuildContext context) {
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
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              Stack(
                clipBehavior: Clip.none,
                children: [
                  // Cover photo
                  BlocBuilder<OtherUserProfileCubit, OtherUserProfileState>(
                    builder: (context, state) {
                      return state.map(
                        loading:
                            (_) =>
                                const SizedBox(height: 180, child: Center(child: CircularProgressIndicator.adaptive())),
                        loaded: (value) {
                          final user = value.user;
                          final imageProvider =
                              (user.coverImageUrl != null && user.coverImageUrl!.isNotEmpty
                                  ? CachedNetworkImageProvider(user.coverImageUrl!) as ImageProvider
                                  : const AssetImage(Assets.coverPlaceHolder));
                          return Column(
                            children: [
                              // Cover + Avatar with overlap
                              Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Container(
                                    height: 180,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: -60,
                                    left: 0,
                                    right: 0,
                                    child: Center(
                                      child: SizedBox(
                                        width: 120,
                                        height: 120,
                                        child: CircleAvatar(
                                          radius: 60,
                                          backgroundColor: Colors.white,
                                          child: CircleAvatar(
                                            radius: 57,
                                            backgroundImage: CachedNetworkImageProvider(value.user.imageUrl),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              // Add spacing after avatar
                              const SizedBox(height: 70),
                              // User name
                              Text(value.user.name, style: AppTextStyles.primaryColorTitleStyle),

                              // Buttons
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 20),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    tabButton(
                                      OtherUserProfilePage.sendCustomKnotRequest,
                                      isActive: OtherUserProfilePage.canSendCustomKnotRequest,
                                      onTap: () async {
                                        var currentUser = await AuthRepository().getCurrentUserData();
                                        if (currentUser != null) {
                                          await NotificationServices().sendNotification(
                                            receiverUid: value.user.uuid,
                                            type: NotificationType.knotRequest,
                                            payload: NotificationPayload(
                                              title: 'Knot Request',
                                              body: "${currentUser.name} Sent you knot request",
                                              image: currentUser.imageUrl,
                                            ),
                                          );
                                        }
                                      },
                                    ),
                                    const SizedBox(height: 20),
                                    tabButton(
                                      OtherUserProfilePage.getKnotReport,
                                      isActive: OtherUserProfilePage.canGetKnotReport,
                                      onTap: () {},
                                    ),
                                  ],
                                ),
                              ),

                              // Profile Info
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
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(color: AppColors.gray),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      padding: const EdgeInsets.all(20),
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
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 100),

                              // Insight Section
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Insight", style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 18)),
                                    const SizedBox(height: 8),
                                    Center(
                                      child: Text(
                                        ProfilePage.insight,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(fontSize: 26, color: AppColors.primaryColor),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                  ],
                                ),
                              ),
                            ],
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
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
