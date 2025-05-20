import 'package:go_router/go_router.dart';
import 'package:soulee/src/features/ChatPage/chat_page.dart';
import 'package:soulee/src/features/ChatPage/chat_room/view/chat_room_view.dart';
import 'package:soulee/src/features/HomePage/create_post_page.dart';
import 'package:soulee/src/features/LogInPage/get_started.dart';
import 'package:soulee/src/features/NavPage/view/nav_wrapper_page.dart';
import 'package:soulee/src/features/auth/presentation/log_in.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';
import 'package:soulee/src/features/feed/presentation/feed_page.dart';
import 'package:soulee/src/features/feed/presentation/post_details_page.dart';

final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(name: GetStarted.route, path: '/', builder: (context, state) => GetStarted()),
    GoRoute(name: FeedPage.route, path: '/${FeedPage.route}', builder: (context, state) => FeedPage()),
    GoRoute(name: LogInPage.route, path: '/${LogInPage.route}', builder: (context, state) => LogInPage()),
    GoRoute(
      name: NavWrapperPage.route,
      path: '/${NavWrapperPage.route}',
      builder: (context, state) => NavWrapperPage(),
    ),
    GoRoute(name: ChatroomView.route, path: '/${ChatroomView.route}', builder: (context, state) => ChatroomView()),
    GoRoute(name: ChatListPage.route, path: '/${ChatListPage.route}', builder: (context, state) => ChatListPage()),
    GoRoute(
      name: CreatePostPage.route,
      path: '/${CreatePostPage.route}',
      builder: (context, state) => CreatePostPage(),
    ),
    GoRoute(
      name: PostDetailsPage.route,
      path: '/${PostDetailsPage.route}',
      builder: (context, state) {
        final post = state.extra as Post;
        return PostDetailsPage(post: post);
      },
    ),
  ],
);
