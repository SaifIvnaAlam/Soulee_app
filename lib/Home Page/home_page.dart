// Your imports stay the same
import 'package:flutter/material.dart';
import 'package:soulee/Home%20Page/voiceover_page.dart';
import '../Trending Page/activity_page.dart';
import '../Chat Page/chat_page.dart';
import '../Knot Page/group_page.dart';
import '../Profile/menu_page.dart';
import '../Profile/notification_page.dart';
import '../components/post_card.dart';
import '../models/media_model.dart';
import 'create_post_page.dart';
import 'reels_page.dart';
import 'home_page2.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  // late TabController _tabController;
  late PageController _pageController;
  bool _fabExpanded = false;
  final bool _hasNotification = true;
  final bool _hasMessage = true;

  void toggleFab() {
    setState(() {
      _fabExpanded = !_fabExpanded;
    });
  }

  @override
  void initState() {
    super.initState();
    // _tabController = TabController(length: 7, vsync: this);
    _pageController = PageController();
  }

  @override
  void dispose() {
    // _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // extendBody: true,
      // appBar: AppBar(
      //   automaticallyImplyLeading: false,
      //   backgroundColor: Colors.white,
      //   elevation: 0,
      //   title: Image.asset('assets/images/soulee.png', height: 34.85, width: 76),
      //   centerTitle: false,
      //   actions: [
      //     IconButton(
      //       icon: const Icon(Icons.search, color: Colors.black),
      //       onPressed: () {
      //         Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchPage()));
      //       },
      //     ),
      //   ],
      //   bottom: PreferredSize(
      //     preferredSize: const Size.fromHeight(72),
      //     child: Container(
      //       width: double.infinity,
      //       color: const Color(0xFFFFF5F4),
      //       child: TabBar(
      //         controller: _tabController,
      //         isScrollable: false,
      //         indicatorSize: TabBarIndicatorSize.tab,
      //         indicatorColor: Colors.red,
      //         labelColor: Colors.red,
      //         unselectedLabelColor: Colors.grey,
      //         labelPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
      //         tabs: [
      //           _tabIcon('assets/images/home.png'),
      //           _tabIcon('assets/images/reel.png'),
      //           _tabIcon('assets/images/runfast.png'),
      //           _tabIcon('assets/images/group.png'),
      //           _tabIcon('assets/images/chat.png', showNotification: _hasMessage),
      //           _tabIcon('assets/images/notification.png', showNotification: _hasNotification),
      //           _tabIcon('assets/images/menu.png'),
      //         ],
      //       ),
      //     ),
      //   ),
      // ),
      body: Stack(
        children: [
          // PageView(
          //   controller: _pageController,
          //   children: [
          //     TabBarView(
          //       controller: _tabController,
          //       physics: const NeverScrollableScrollPhysics(),
          //       children: [
          //         const MainFeed(),
          //         const ReelsPage(),
          //         const ActivityPage(),
          //         const GroupPage(),
          //         const ChatPage(),
          //         const NotificationPage(),
          //         const MenuPage(),
          //       ],
          //     ),
          //     const HomePage2(),
          //   ],
          // ),
          Positioned(
            bottom: 30,
            right: 20,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_fabExpanded) ...[
                  _fabOption("Post", Icons.edit, () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const CreatePostPage()));
                  }),
                  const SizedBox(height: 10),
                  _fabOption("Voice", Icons.mic, () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const VoiceOverPage()));
                  }),
                  const SizedBox(height: 10),
                  _fabOption("Live Stream", Icons.podcasts, () {}),
                  const SizedBox(height: 10),
                  _fabOption("Memories", Icons.image, () {}),
                  const SizedBox(height: 10),
                ],
                FloatingActionButton(
                  backgroundColor: const Color(0xFFFF675C),
                  onPressed: toggleFab,
                  child: Icon(_fabExpanded ? Icons.close : Icons.add, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tabIcon(String assetPath, {bool showNotification = false}) {
    return Tab(
      icon: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 2.0),
              child: SizedBox(
                height: 28,
                width: 28,
                child: Image.asset(assetPath, fit: BoxFit.contain),
              ),
            ),
          ),
          if (showNotification)
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _fabOption(String label, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: () {
        onTap();
        toggleFab();
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFFF675C)),
            padding: const EdgeInsets.all(10),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
            ),
            child: Text(label, style: const TextStyle(fontSize: 14, color: Colors.black)),
          ),
        ],
      ),
    );
  }
}



Widget _pageTemplate(String title) {
  return Scaffold(
    backgroundColor: Colors.white,
    body: Center(child: Text(title, style: const TextStyle(fontSize: 20))),
  );
}






