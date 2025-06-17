import 'package:flutter/material.dart';
import 'package:soulee/src/core/helpers/hive_helper.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/Profile/domain/models/about_item_model.dart';
import 'package:soulee/src/features/Profile/presentation/components/cover_and_left_side_profile_image.dart';
import 'package:soulee/src/features/Profile/presentation/components/profile_about_section.dart';
import 'package:soulee/src/features/auth/domain/models/business_profile.dart';
import 'package:soulee/src/features/auth/presentation/components/app_app_bar.dart';
import '../../auth/domain/models/user.dart';

class BusinessProfilePage extends StatefulWidget {
  static const String route = 'business_profile_page';

  const BusinessProfilePage({Key? key, required this.user, required this.busiProf}) : super(key: key);

  final Userx user;
  final BusinessProfile busiProf;

  @override
  State<BusinessProfilePage> createState() => _BusinessProfilePageState();
}

class _BusinessProfilePageState extends State<BusinessProfilePage> {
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
                    items: [
                      [
                        AboutItem(svgAsset: Assets.personSvg, text: widget.busiProf.ownerName),
                        AboutItem(svgAsset: Assets.businessIdSvg, text: widget.busiProf.regiNumber),
                      ],
                      [
                        AboutItem(svgAsset: Assets.locationMarkerSvg, text: widget.busiProf.currentAddress),
                        AboutItem(svgAsset: Assets.emailEnvelopeSvg, text: widget.user.email),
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
