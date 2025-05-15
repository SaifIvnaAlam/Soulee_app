import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:soulee/src/features/LogInPage/professional_service_page.dart';
import 'age_picker_page.dart';
import 'location_picker_page.dart';
import 'knot_friend_page.dart';

class GroupPage extends StatefulWidget {
  const GroupPage({super.key});

  @override
  State<GroupPage> createState() => _GroupPageState();
}

class _GroupPageState extends State<GroupPage> {
  bool isKnotTabActive = true;

  @override
  Widget build(BuildContext context) => _pageTemplate(context, "Knot");

  Widget _pageTemplate(BuildContext context, String title) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Back Button
              Row(
                children: [

                ],
              ),
              const SizedBox(height: 8),

              // Tabs
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _tabButton(
                    "Knots",
                    isActive: isKnotTabActive,
                    icon: Icons.group,
                    onTap: () {
                    setState(() => isKnotTabActive = true);
                    Get.to(() => const KnotFriendPage());
                  },
                  ),
                  const SizedBox(width: 16),
                  _tabButton(
                    "Connection",
                    isActive: !isKnotTabActive,
                    icon: Icons.link,
                    onTap: () {
                      setState(() => isKnotTabActive = true);
                      Get.to(() => const ProfessionalServicePage());
                    }
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Profile Image and Name
              Column(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundImage:
                    AssetImage('assets/images/farhan.png'), // use correct image
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Farhan',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '😂 Funny   🧠 Gossiping',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Hobbies Section
              _sectionTitle('Hobbies'),
              const SizedBox(height: 12),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 20,
                runSpacing: 16,
                children: [
                  _iconLabel('assets/images/skateboard.png', 'Skateboard'),
                  _iconLabel('assets/images/bademinton.png', 'Badminton'),
                  _iconLabel('assets/images/basketball.png', 'Basketball'),
                  _iconLabel('assets/images/cardrive.png', 'Car Drive'),
                ],
              ),
              const SizedBox(height: 24),

              // Preferences Section
              _sectionTitle('Preferences'),
              const SizedBox(height: 12),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 20,
                runSpacing: 16,
                children: [
                  _iconLabel('assets/images/comfort.png', 'Comfort'),
                  _iconLabel('assets/images/aesthetics.png', 'Aesthetics'),
                  _iconLabel('assets/images/careerpath.png', 'Career Path'),
                  _iconLabel('assets/images/lifestyle.png', 'Life Style'),
                ],
              ),
              const Spacer(),

              // Bottom Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _bottomButton(context, Icons.arrow_drop_down, "Select", () {}),
                  Container(
                    height: 56,
                    width: 56,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFF675C),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.link, color: Colors.white),
                  ),
                  _bottomButton(context, Icons.filter_list, "Filter", () {}),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tabButton(String label, {required bool isActive, required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFFF675C) : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFFF675C)),
          boxShadow: isActive
              ? [const BoxShadow(color: Colors.black12, blurRadius: 4)]
              : [],
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isActive ? Colors.white : const Color(0xFFFF675C),
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: isActive ? Colors.white : const Color(0xFFFF675C),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _iconLabel(String assetPath, String label) {
    return Column(
      children: [
        Container(
          height: 56,
          width: 56,
          decoration: BoxDecoration(
            color: const Color(0xFFFFF5F4),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Image.asset(assetPath, height: 32, width: 32),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }

  Widget _bottomButton(BuildContext context, IconData icon, String label, VoidCallback onPressed) {
    return ElevatedButton.icon(
      onPressed: () {
        if (label == "Select") {
          showModalBottomSheet(
            context: context,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (context) => Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _optionButton(
                    "Not Like Me",
                    Icons.thumb_down,
                    () => Navigator.pop(context),
                    isLike: false,
                  ),
                  _optionButton(
                    "As Like Me",
                    Icons.thumb_up,
                    () => Navigator.pop(context),
                    isLike: true,
                  ),
                ],
              ),
            ),
          );
        } else if (label == "Filter") {
          showModalBottomSheet(
            context: context,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (context) => Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _optionButton(
                    "Control Age",
                    Icons.calendar_today,
                    () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AgePickerPage(),
                        ),
                      );
                    },
                  ),
                  _optionButton(
                    "Select Area",
                    Icons.location_on,
                    () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LocationPickerPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        } else {
          onPressed();
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFFF675C),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      ),
      icon: Icon(icon),
      label: Text(label),
    );
  }

  Widget _optionButton(String label, IconData icon, VoidCallback onPressed, {bool isLike = false}) {
    return Container(
      width: double.infinity,
      height: 56,
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isLike ? const Color(0xFF4285F4) : const Color(0xFFFF675C)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: isLike ? const Color(0xFF4285F4) : const Color(0xFFFF675C),
                  size: 24,
                ),
                const SizedBox(width: 12),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: isLike ? const Color(0xFF4285F4) : const Color(0xFFFF675C),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
