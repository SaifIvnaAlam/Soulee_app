import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/features/LogInPage/professional_service_page.dart';
import 'age_picker_page.dart';
import 'location_picker_page.dart';
import 'knot_friend_page.dart';

class GroupPage extends StatefulWidget {
  GroupPage({super.key, required this.isActive});

  final bool isActive;

  @override
  State<GroupPage> createState() => _GroupPageState();
}

class _GroupPageState extends State<GroupPage> {
  bool _hasAnimated = false;
  late final int userCount;

  @override
  void initState() {
    super.initState();
    userCount = getUserCount();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Subscribe once to NavigationCubit stream
    final navigationCubit = context.read<NavigationCubit>();
    navigationCubit.stream.listen((pageIndex) {
      if (pageIndex == 2 && !_hasAnimated) {
        setState(() {
          _hasAnimated = true;
        });
      }
    });

    // Also check initial state on first build:
    if (navigationCubit.state == 2 && !_hasAnimated) {
      setState(() {
        _hasAnimated = true;
      });
    }
  }

  /// Base date: 30 July 2025, 12:00 AM
  DateTime get baseDate => DateTime(2025, 7, 25, 0, 0, 0);

  /// Returns the simulated user count
  int getUserCount() {
    const int initialUsers = 50000;
    final now = DateTime.now();
    final duration = now.difference(baseDate);
    final int halfDaysElapsed = duration.inHours ~/ 12;

    int additionalUsers = 0;

    for (int i = 0; i < halfDaysElapsed; i++) {
      final random = Random(i + 2025);
      additionalUsers += random.nextInt(21);
    }

    return initialUsers + additionalUsers;
  }

  @override
  Widget build(BuildContext context) {
    final NumberFormat formatter = NumberFormat.decimalPattern();

    return Scaffold(
      body: Stack(
        children: [
          const _GroupContent(),
          Container(
            color: Colors.white.withOpacity(0.92),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // User Count
                  if (_hasAnimated)
                    TweenAnimationBuilder<int>(
                      tween: IntTween(begin: 0, end: userCount),
                      duration: const Duration(seconds: 2),
                      builder: (context, value, _) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.person, color: Colors.green.shade800, size: 32),
                            const SizedBox(width: 8),
                            Text(
                              '${formatter.format(value)} users registered',
                              style: TextStyle(
                                fontSize: 22.sp,
                                color: Colors.green.shade800,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        );
                      },
                    ),

                  const SizedBox(height: 24),

                  Icon(Icons.lock_clock, size: 64, color: Colors.grey),
                  SizedBox(height: 12),
                  Text(
                    "Coming Soon",
                    style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold, color: Colors.black54),
                  ),
                  SizedBox(height: 8),
                  Text("This feature is under development.", style: TextStyle(fontSize: 14.sp, color: Colors.black45)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GroupContent extends StatefulWidget {
  const _GroupContent();

  @override
  State<_GroupContent> createState() => _GroupContentState();
}

class _GroupContentState extends State<_GroupContent> {
  bool isKnotTabActive = true;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 8),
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
                    setState(() => isKnotTabActive = false);
                    Get.to(() => const ProfessionalServicePage());
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            const CircleAvatar(radius: 40, backgroundImage: AssetImage('assets/images/farhan.png')),
            SizedBox(height: 8),
            Text('Farhan', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
            SizedBox(height: 4),
            Text('😂 Funny   🧠 Gossiping', style: TextStyle(fontSize: 14.sp, color: Colors.grey)),
            const SizedBox(height: 24),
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
            // const Spacer(),
            SizedBox(height: 99),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _bottomButton(context, Icons.arrow_drop_down, "Select", () {}),
                Container(
                  height: 56,
                  width: 56,
                  decoration: const BoxDecoration(color: Color(0xFFFF675C), shape: BoxShape.circle),
                  child: Icon(Icons.link, color: Colors.white),
                ),
                _bottomButton(context, Icons.filter_list, "Filter", () {}),
              ],
            ),
            const SizedBox(height: 16),
          ],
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
          color: isActive ? Color(0xFFFF675C) : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFFF675C)),
          boxShadow: isActive ? [const BoxShadow(color: Colors.black12, blurRadius: 4)] : [],
        ),
        child: Row(
          children: [
            Icon(icon, color: isActive ? Colors.white : Color(0xFFFF675C), size: 20),
            SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(color: isActive ? Colors.white : Color(0xFFFF675C), fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(title, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
    );
  }

  Widget _iconLabel(String assetPath, String label) {
    return Column(
      children: [
        Container(
          height: 56,
          width: 56,
          decoration: const BoxDecoration(color: Color(0xFFFFF5F4), shape: BoxShape.circle),
          child: Center(child: Image.asset(assetPath, height: 32, width: 32)),
        ),
        SizedBox(height: 6),
        Text(label, style: TextStyle(fontSize: 12.sp)),
      ],
    );
  }

  Widget _bottomButton(BuildContext context, IconData icon, String label, VoidCallback onPressed) {
    return ElevatedButton.icon(
      onPressed: () {
        if (label == "Select") {
          _showSelectBottomSheet(context);
        } else if (label == "Filter") {
          _showFilterBottomSheet(context);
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

  void _showSelectBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder:
          (_) => Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _optionButton("Not Like Me", Icons.thumb_down, () => Navigator.pop(context), isLike: false),
                _optionButton("As Like Me", Icons.thumb_up, () => Navigator.pop(context), isLike: true),
              ],
            ),
          ),
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder:
          (_) => Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _optionButton("Control Age", Icons.calendar_today, () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const AgePickerPage()));
                }),
                _optionButton("Select Area", Icons.location_on, () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const LocationPickerPage()));
                }),
              ],
            ),
          ),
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
                Icon(icon, color: isLike ? const Color(0xFF4285F4) : const Color(0xFFFF675C), size: 24),
                SizedBox(width: 12),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 16.sp,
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
