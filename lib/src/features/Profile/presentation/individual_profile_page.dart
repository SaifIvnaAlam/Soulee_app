// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:soulee/src/core/helpers/hive_helper.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/features/Profile/presentation/components/bottom_tab_section.dart';
import 'package:soulee/src/features/Profile/presentation/components/compatibility_and_knot_request_btn.dart';
import 'package:soulee/src/features/Profile/presentation/components/compatibility_section.dart';

import 'package:soulee/src/features/Profile/presentation/components/cover_and_profile_image.dart';
import 'package:soulee/src/features/Profile/presentation/components/individual_profile_section.dart';
import 'package:soulee/src/features/Profile/presentation/components/insight_section.dart';
import 'package:soulee/src/features/Profile/presentation/components/individual_user_extra_info.dart';
import 'package:soulee/src/features/auth/presentation/components/app_app_bar.dart';

import '../../auth/domain/models/individual_profile.dart';
import '../../auth/domain/models/user.dart';

class IndividualProfilePage extends StatefulWidget {
  static const String route = 'individual_profile_page';

  const IndividualProfilePage({Key? key, required this.user, required this.indiProf}) : super(key: key);

  final Userx user;
  final IndividualProfile indiProf;

  @override
  State<IndividualProfilePage> createState() => _IndividualProfilePageState();
}

class _IndividualProfilePageState extends State<IndividualProfilePage> {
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
            CoverAndProfileImage(user: widget.user),
            SizedBox(height: 50),
            Text(widget.user.name, style: AppTextStyles.primaryColorTitleStyle),
            if (isCurentUser) CompatibilityAndKnotRequestBtn(),
            IndividualProfileSection(),
            if (isCurentUser) CompatibilitySection(),
            InsightSection(),
            SizedBox(height: 8),
            //usertypes profile section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: IndividualUserExtraInfo(indiProf: widget.indiProf),
            ),
            SizedBox(height: 8),
            BottomTabSection(selectedCategory: selectedCategory, categories: categories),
            // LifeMirrorTab(selectedCategoryName: selectedCategoryName, images: images),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
