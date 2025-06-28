import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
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

  // History for tab navigation to react on back button press
  final List<int> _tabNavigationHistory = [0];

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
      listenWhen: (previous, current) {
        return current.maybeMap(loaded: (loadedState) => loadedState.newNotification != null, orElse: () => false);
      },
      listener: (context, state) {
        state.mapOrNull(
          loaded: (loadedState) {
            if (loadedState.newNotification != null) {
              context.read<NotificationCubit>().showInAppNotification(loadedState.newNotification!);
            }
          },
        );
      },
      // Tab Navigation reaction on back button press based on history
      child: PopScope<Object?>(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, Object? result) async {
          if (didPop) return;

          if (_tabNavigationHistory.length > 1) {
            _tabNavigationHistory.removeLast();
            context.read<NavigationCubit>().navigateTo(_tabNavigationHistory.last);
          } else {
            // Exit confirmation if in the 0th position of stack
            final shouldExit = await showDialog<bool>(
              context: context,
              builder:
                  (_) => AlertDialog.adaptive(
                    title: const Text('Exit App'),
                    content: const Text('Are you sure you want to exit?'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
                      TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Exit')),
                    ],
                  ),
            );

            // Close the app, if true
            if (shouldExit ?? false) {
              SystemNavigator.pop();
            }
          }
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
              IconButton(
                onPressed: () => context.pushNamed(SearchPage.route),
                icon: const Icon(Icons.search, size: 30),
              ),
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
                    final isNotificationIcon = index == 4;

                    return GestureDetector(
                      onTap: () {
                        // Store navigation history
                        if (_tabNavigationHistory.isEmpty || _tabNavigationHistory.last != index) {
                          _tabNavigationHistory.add(index);
                        }

                        // Navigate to the selected tab
                        context.read<NavigationCubit>().navigateTo(index);

                        // if (isNotificationIcon) {
                        //   context.read<NotificationCubit>().markAllAsRead();
                        // }
                      },
                      child: BlocBuilder<NavigationCubit, int>(
                        builder: (context, currentPageIndex) {
                          final iconPath = currentPageIndex == index ? selectedItem[index] : unselectedItem[index];
                          final iconWidget = Image.asset(iconPath, height: 32, width: 32);

                          if (isNotificationIcon) {
                            return BlocBuilder<NotificationCubit, NotificationState>(
                              builder: (context, notifState) {
                                final unreadCount = notifState.mapOrNull(loaded: (state) => state.unreadCount) ?? 0;

                                return Badge(
                                  label: Text('$unreadCount'),
                                  isLabelVisible: unreadCount > 0,
                                  backgroundColor: AppColors.primaryColor,
                                  child: iconWidget,
                                );
                              },
                            );
                          }

                          return iconWidget;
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
      ),
    );
  }
}
