import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:soulee/src/features/ChatPage/chat_page.dart';

import 'package:soulee/src/features/ChatPage/chat_room/view/chat_room_view.dart';
import 'package:soulee/src/features/HomePage/reel_video_page.dart';
import 'package:soulee/src/features/HomePage/search_page.dart';
import 'package:soulee/src/features/KnotPage/group_page.dart';
import 'package:soulee/src/features/feed/presentation/feed_wrapper.dart';
import 'package:soulee/src/features/Profile/menu_page.dart';
import 'package:soulee/src/features/Profile/notification_page.dart';
import 'package:soulee/src/features/TrendingPage/activity_page.dart';
import '../controller/nav_page_controller.dart';

class NavWrapperPage extends GetView<NavPageController> {
  NavWrapperPage({super.key});
  static String route = 'nev_wrapper_page';

  NavPageController navPageController = Get.put(NavPageController());

  final List<String> selectedItem = [
    'assets/icons/home_selected.png',
    'assets/icons/run_fast_selected.png',
    'assets/icons/group_selected.png',
    'assets/icons/reel_selected.png',
    'assets/icons/notification_selected.png',
    'assets/icons/menu_selected.png',
  ];
  final List<String> unselectedItem = [
    'assets/icons/home_unselected.png',
    'assets/icons/run_fast_unselected.png',
    'assets/icons/group_unselected.png',
    'assets/icons/reel_unselect.png',
    'assets/icons/notification_unselect.png',
    'assets/icons/menu_unselect.png',
  ];

  final List<Widget> pageList = [
    // MainFeed(),
    FeedWrapper(),
    ActivityPage(),
    GroupPage(),
    ReelVideoPage(),
    NotificationPage(),
    MenuPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Container(
          margin: EdgeInsets.only(left: 16),
          height: 40,
          width: 100,
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage('assets/images/soulee.png'), fit: BoxFit.cover),
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {
              Get.to(SearchPage());
            },
            icon: Icon(Icons.search, size: 30),
          ),
          IconButton(
            onPressed: () {
              context.pushNamed(ChatListPage.route);
            },
            icon: Image.asset('assets/icons/chat_unselect.png', width: 30, height: 30),
          ),
        ],

        // Image.asset('assets/images/soulee.png',),
        // automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          Container(
            // TO Do: change color
            color: Colors.white,
            height: 52,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () {
                    navPageController.pageIndex.value = 0;
                  },
                  child: Obx(
                    () =>
                        navPageController.pageIndex.value == 0
                            ? Image.asset(selectedItem[0], height: 32, width: 32)
                            : Image.asset(unselectedItem[0], height: 32, width: 32),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    navPageController.pageIndex.value = 1;
                  },
                  child: Obx(
                    () =>
                        navPageController.pageIndex.value == 1
                            ? Image.asset(selectedItem[1], height: 32, width: 32)
                            : Image.asset(unselectedItem[1], height: 32, width: 32),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    navPageController.pageIndex.value = 2;
                  },
                  child: Obx(
                    () =>
                        navPageController.pageIndex.value == 2
                            ? Image.asset(selectedItem[2], height: 32, width: 32)
                            : Image.asset(unselectedItem[2], height: 32, width: 32),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    navPageController.pageIndex.value = 3;
                  },
                  child: Obx(
                    () =>
                        navPageController.pageIndex.value == 3
                            ? Image.asset(selectedItem[3], height: 32, width: 32)
                            : Image.asset(unselectedItem[3], height: 32, width: 32),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    navPageController.pageIndex.value = 4;
                  },
                  child: Obx(
                    () =>
                        navPageController.pageIndex.value == 4
                            ? Image.asset(selectedItem[4], height: 32, width: 32)
                            : Image.asset(unselectedItem[4], height: 32, width: 32),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    navPageController.pageIndex.value = 5;
                  },
                  child: Obx(
                    () =>
                        navPageController.pageIndex.value == 5
                            ? Image.asset(selectedItem[5], height: 32, width: 32)
                            : Image.asset(unselectedItem[5], height: 32, width: 32),
                  ),
                ),
              ],
            ),
          ),

          Expanded(child: Obx(() => pageList[navPageController.pageIndex.value])),
        ],
      ),

      // body: Center(child: Text('Main Bottom Nav Screen'),),
      // bottomNavigationBar: Obx(
      //       () => BottomNavigationBar(
      //     type: BottomNavigationBarType.fixed,
      //
      //     backgroundColor: Colors.white,
      //
      //     // sele
      //     // selectedLabelStyle: GoogleFonts.roboto(fontSize: 12,fontWeight: FontWeight.w700,color: Colors.white),
      //     currentIndex: navPageController.pageIndex.value,
      //     onTap: (index) {
      //       navPageController.pageIndex.value = index;
      //       // _selectedIndex = index;
      //       // if (mounted) {
      //       //   setState(() {});
      //       // }
      //     },
      //     selectedItemColor: Color(0xff82B641),
      //     unselectedItemColor: Color(0xff718096),
      //     showSelectedLabels: true,
      //     showUnselectedLabels: true,
      //     items: [
      //       // BottomNavigationBarItem(icon: Icon(Icons.add), label: 'Add Task'),
      //       BottomNavigationBarItem(
      //         activeIcon: Image.asset(
      //           selectedItem[0],
      //           height: 24,
      //           width: 24,
      //         ),
      //         icon: Image.asset(
      //           unselectedItem[0],
      //           height: 24,
      //           width: 24,
      //         ),
      //         label: 'Home',
      //       ),
      //
      //       BottomNavigationBarItem(
      //         activeIcon: Image.asset(
      //           selectedItem[1],
      //           height: 24,
      //           width: 24,
      //         ),
      //         icon: Image.asset(
      //           unselectedItem[1],
      //           height: 24,
      //           width: 24,
      //         ),
      //         label: 'Gallery',
      //       ),
      //
      //       BottomNavigationBarItem(
      //         activeIcon: Image.asset(
      //           selectedItem[2],
      //           height: 24,
      //           width: 24,
      //         ),
      //         icon: Image.asset(
      //           unselectedItem[2],
      //           height: 24,
      //           width: 24,
      //         ), //favorite_unselected
      //         label: 'Notifications',
      //       ),
      //
      //       BottomNavigationBarItem(
      //         activeIcon: Image.asset(
      //           selectedItem[3],
      //           height: 24,
      //           width: 24,
      //         ),
      //         icon: Image.asset(
      //           unselectedItem[3],
      //           height: 24,
      //           width: 24,
      //         ),
      //         label: 'Settings',
      //       ),
      //     ],
      //   ),
      // ),
    );
  }
}
