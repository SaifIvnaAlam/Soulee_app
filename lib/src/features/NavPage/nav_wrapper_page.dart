import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/features/KnotPage/group_page.dart';
import 'package:soulee/src/features/feed/presentation/feed_wrapper.dart';
import 'package:soulee/src/features/Profile/menu_page.dart';
import 'package:soulee/src/features/TrendingPage/activity_page.dart';
import 'package:soulee/src/features/notification/application/cubit/notification_cubit.dart';
import 'package:soulee/src/features/notification/presentation/notification_page.dart';
import 'package:soulee/src/features/thread_videos/presentations/videos_page.dart';

// Cubit for Navigation State
class NavigationCubit extends Cubit<int> {
  NavigationCubit() : super(0);

  void navigateTo(int pageIndex) {
    if (state != pageIndex) {
      emit(pageIndex);
    }
  }

  void reset() {
    emit(0);
  }
}

// Route builder for Go Router
class NavWrapper {
  static Widget routeBuilder(BuildContext context, GoRouterState state) {
    return BlocProvider(create: (context) => NavigationCubit(), child: const NavWrapperPage());
  }
}

// UI code
class NavWrapperPage extends StatefulWidget {
  const NavWrapperPage({super.key});
  static String route = 'nev_wrapper_page';

  @override
  State<NavWrapperPage> createState() => _NavWrapperPageState();
}

class _NavWrapperPageState extends State<NavWrapperPage> {
  @override
  void initState() {
    context.read<NotificationCubit>().startListening();
    super.initState();
  }

  final List<String> selectedItem = const [
    'assets/icons/home_selected.png',
    'assets/icons/run_fast_selected.png',
    'assets/icons/group_selected.png',
    'assets/icons/reel_selected.png',
    'assets/icons/notification_selected.png',
    'assets/icons/menu_selected.png',
  ];

  final List<String> unselectedItem = const [
    'assets/icons/home_unselected.png',
    'assets/icons/run_fast_unselected.png',
    'assets/icons/group_unselected.png',
    'assets/icons/reel_unselect.png',
    'assets/icons/notification_unselect.png',
    'assets/icons/menu_unselect.png',
  ];

  final List<Widget> pageList = const [
    FeedWrapper(),
    ActivityPage(),
    GroupPage(),
    VideosPage(),
    NotificationPage(),
    MenuPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocListener<NotificationCubit, NotificationState>(
      listener: (context, state) {
        state.mapOrNull(
          newNotificationReceived: (n) {
            context.read<NotificationCubit>().showInAppNotification(n.newNotification);
          },
        );
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Container(
            margin: const EdgeInsets.only(left: 16),
            height: 40,
            width: 100,
            decoration: const BoxDecoration(
              image: DecorationImage(image: AssetImage('assets/images/soulee.png'), fit: BoxFit.cover),
            ),
          ),
          actions: [
            IconButton(onPressed: () => context.pushNamed(SearchPage.route), icon: const Icon(Icons.search, size: 30)),
            IconButton(
              onPressed: () => context.pushNamed(ChatListPage.route),
              icon: Image.asset('assets/icons/chat_unselect.png', width: 30, height: 30),
            ),
          ],
        ),
        body: Column(
          children: [
            Container(
              color: Colors.white,
              height: 52,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(pageList.length, (index) {
                  return GestureDetector(
                    onTap: () {
                      context.read<NavigationCubit>().navigateTo(index);
                    },
                    child: BlocBuilder<NavigationCubit, int>(
                      builder: (context, currentPageIndex) {
                        final iconPath = currentPageIndex == index ? selectedItem[index] : unselectedItem[index];
                        return Image.asset(iconPath, height: 32, width: 32);
                      },
                    ),
                  );
                }),
              ),
            ),
            Expanded(
              child: BlocBuilder<NavigationCubit, int>(
                builder: (context, pageIndex) {
                  return IndexedStack(index: pageIndex, children: pageList);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
