// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../HomePage/home_page2.dart';
// import '../../MainFeed/view/main_feed_view.dart';
//
// class PageViewView extends StatefulWidget {
//   const PageViewView({super.key});
//
//   @override
//   State<PageViewView> createState() => _PageViewExampleState();
// }
//
// class _PageViewExampleState extends State<PageViewView> with TickerProviderStateMixin {
//   late PageController _pageViewController;
//   late TabController _tabController;
//   late List<Widget> _pages;
//   int _currentPageIndex = 0;
//
//   @override
//   void initState() {
//     super.initState();
//     _pages = [
//       MainFeed(),
//       HomePage2(),
//     ];
//     _pageViewController = PageController();
//     _tabController = TabController(length: _pages.length, vsync: this);
//   }
//
//   @override
//   void dispose() {
//     _pageViewController.dispose();
//     _tabController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//
//
//           PageIndicator(
//             tabController: _tabController,
//             currentPageIndex: _currentPageIndex,
//             onUpdateCurrentPageIndex: _updateCurrentPageIndex,
//             isOnDesktopAndWeb: true,
//           ),
//           Expanded(
//             child: PageView(
//               controller: _pageViewController,
//               onPageChanged: _handlePageViewChanged,
//               scrollDirection: Axis.horizontal,
//               children: _pages,
//             ),
//           ),
//
//
//
//
//         ],
//       ),
//     );
//   }
//
//   void _handlePageViewChanged(int currentPageIndex) {
//     if (!_isOnDesktopAndWeb) return;
//
//     _tabController.index = currentPageIndex;
//     setState(() {
//       _currentPageIndex = currentPageIndex;
//     });
//   }
//
//   void _updateCurrentPageIndex(int index) {
//     _tabController.index = index;
//     _pageViewController.animateToPage(
//       index,
//       duration: const Duration(milliseconds: 400),
//       curve: Curves.easeInOut,
//     );
//     setState(() {
//       _currentPageIndex = index;
//     });
//   }
//
//   bool get _isOnDesktopAndWeb =>
//       kIsWeb ||
//           switch (defaultTargetPlatform) {
//             TargetPlatform.macOS || TargetPlatform.linux || TargetPlatform.windows => true,
//             TargetPlatform.android || TargetPlatform.iOS || TargetPlatform.fuchsia => false,
//           };
// }
//
// class PageIndicator extends StatelessWidget {
//   const PageIndicator({
//     super.key,
//     required this.tabController,
//     required this.currentPageIndex,
//     required this.onUpdateCurrentPageIndex,
//     required this.isOnDesktopAndWeb,
//   });
//
//   final int currentPageIndex;
//   final TabController tabController;
//   final void Function(int) onUpdateCurrentPageIndex;
//   final bool isOnDesktopAndWeb;
//
//   @override
//   Widget build(BuildContext context) {
//     if (!isOnDesktopAndWeb) {
//       return const SizedBox.shrink();
//     }
//
//     final ColorScheme colorScheme = Theme.of(context).colorScheme;
//
//     return Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: <Widget>[
//           IconButton(
//             splashRadius: 16.0,
//             padding: EdgeInsets.zero,
//             onPressed: () {
//               if (currentPageIndex > 0) {
//                 onUpdateCurrentPageIndex(currentPageIndex - 1);
//               }
//             },
//             icon: const Icon(Icons.arrow_left_rounded, size: 32.0),
//           ),
//           TabPageSelector(
//             controller: tabController,
//             color: Colors.grey,
//             selectedColor: Colors.red,
//           ),
//           IconButton(
//             splashRadius: 16.0,
//             padding: EdgeInsets.zero,
//             onPressed: () {
//               if (currentPageIndex < tabController.length - 1) {
//                 onUpdateCurrentPageIndex(currentPageIndex + 1);
//               }
//             },
//             icon: const Icon(Icons.arrow_right_rounded, size: 32.0),
//           ),
//         ],
//       ),
//     );
//   }
// }





import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:soulee/src/features/HomePage/home_page2.dart';
import 'package:soulee/src/features/MainFeed/view/main_feed_view.dart';


class PageViewView extends StatefulWidget {
  const PageViewView({super.key});

  @override
  State<PageViewView> createState() => _PageViewExampleState();
}

class _PageViewExampleState extends State<PageViewView> with TickerProviderStateMixin {
  late PageController _pageViewController;
  late TabController _tabController;
  late List<Widget> _pages;
  int _currentPageIndex = 0;

  @override
  void initState() {
    super.initState();
    _pages = [
      MainFeed(),
      HomePage2(),
    ];
    _pageViewController = PageController();
    _tabController = TabController(length: _pages.length, vsync: this);

    // Add listener to sync indicator while scrolling
    _pageViewController.addListener(() {
      final newPageIndex = _pageViewController.page?.round() ?? 0;
      if (newPageIndex != _currentPageIndex) {
        setState(() {
          _currentPageIndex = newPageIndex;
          _tabController.index = newPageIndex;
        });
      }
    });
  }

  @override
  void dispose() {
    _pageViewController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          PageIndicator(
            tabController: _tabController,
            currentPageIndex: _currentPageIndex,
            onUpdateCurrentPageIndex: _updateCurrentPageIndex,
            isOnDesktopAndWeb: true,
          ),
          Expanded(
            child: PageView(
              controller: _pageViewController,
              onPageChanged: _handlePageViewChanged,
              scrollDirection: Axis.horizontal,
              children: _pages,
            ),
          ),
        ],
      ),
    );
  }

  void _handlePageViewChanged(int currentPageIndex) {
    if (!_isOnDesktopAndWeb) return;

    _tabController.index = currentPageIndex;
    setState(() {
      _currentPageIndex = currentPageIndex;
    });
  }

  void _updateCurrentPageIndex(int index) {
    _tabController.index = index;
    _pageViewController.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
    setState(() {
      _currentPageIndex = index;
    });
  }

  bool get _isOnDesktopAndWeb =>
      kIsWeb ||
          switch (defaultTargetPlatform) {
            TargetPlatform.macOS || TargetPlatform.linux || TargetPlatform.windows => true,
            TargetPlatform.android || TargetPlatform.iOS || TargetPlatform.fuchsia => false,
          };
}

class PageIndicator extends StatelessWidget {
  const PageIndicator({
    super.key,
    required this.tabController,
    required this.currentPageIndex,
    required this.onUpdateCurrentPageIndex,
    required this.isOnDesktopAndWeb,
  });

  final int currentPageIndex;
  final TabController tabController;
  final void Function(int) onUpdateCurrentPageIndex;
  final bool isOnDesktopAndWeb;

  @override
  Widget build(BuildContext context) {
    if (!isOnDesktopAndWeb) {
      return const SizedBox.shrink();
    }

    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          TabPageSelector(
            controller: tabController,
            color: Colors.grey,
            selectedColor: Colors.red,
          ),

        ],
      ),
    );
  }
}
