import 'package:flutter/material.dart';
import 'package:soulee/src/core/helpers/hive_helper.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/Profile/domain/models/about_item_model.dart';
import 'package:soulee/src/features/Profile/presentation/components/cover_and_left_side_profile_image.dart';
import 'package:soulee/src/features/Profile/presentation/components/profile_about_section.dart';
import 'package:soulee/src/features/auth/presentation/components/app_app_bar.dart';

import '../../auth/domain/models/individual_profile.dart';
import '../../auth/domain/models/user.dart';

class BusinessProfilePage extends StatefulWidget {
  static const String route = 'business_profile_page';

  const BusinessProfilePage({Key? key, required this.user, required this.indiProf}) : super(key: key);

  final Userx user;
  final IndividualProfile indiProf;

  @override
  State<BusinessProfilePage> createState() => _IndividualProfilePageState();
}

class _IndividualProfilePageState extends State<BusinessProfilePage> {
  final List<String> categories = ['Feed', 'Memories', 'Affiliations', 'Love Languages', 'Life Mirror', 'Thoughts'];
  int selectedCategory = 0;
  bool isCurentUser = false;

  _checkCurentUser() async {
    String? currentUserId = await HiveHelper.getCurrentUserId();
    isCurentUser = widget.user.uuid == currentUserId;
    setState(() {});
  }

  @override
  void initState() {
    _checkCurentUser();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBar(title: 'Profile'),
      body: SingleChildScrollView(
        child: Column(
          spacing: 10,
          children: [
            CoverAndLeftSideProfileImage(user: widget.user),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  SizedBox(height: 50),
                  ProfileAboutSection(
                    title: 'About',
                    items: const [
                      [
                        AboutItem(svgAsset: Assets.personSvg, text: 'Jane Cooper'),
                        AboutItem(svgAsset: Assets.businessIdSvg, text: '546547'),
                      ],
                      [
                        AboutItem(svgAsset: Assets.locationMarkerSvg, text: 'Bangladesh'),
                        AboutItem(svgAsset: Assets.emailEnvelopeSvg, text: 'contact@souleeapp.com'),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
