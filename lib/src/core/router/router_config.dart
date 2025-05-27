import 'package:go_router/go_router.dart';
import 'package:soulee/src/features/Chat/call_screen_page.dart';
import 'package:soulee/src/features/Chat/chat_page.dart';
import 'package:soulee/src/features/Chat/chat_room/view/chat_room_view.dart';
import 'package:soulee/src/features/HomePage/search_page.dart';
import 'package:soulee/src/features/Profile/presentation/profile_page.dart';
import 'package:soulee/src/features/auth/domain/models/user.dart';
import 'package:soulee/src/features/auth/presentation/account_type_page.dart';
import 'package:soulee/src/features/auth/presentation/create_profile.dart';
import 'package:soulee/src/features/auth/presentation/email_verification_page.dart';
import 'package:soulee/src/features/auth/presentation/reset_password_page.dart';
import 'package:soulee/src/features/feed/presentation/create_post_page.dart';
import 'package:soulee/src/features/LogInPage/get_started.dart';
import 'package:soulee/src/features/NavPage/view/nav_wrapper_page.dart';
import 'package:soulee/src/features/auth/presentation/rest_password_emai_success_page.dart';
import 'package:soulee/src/features/auth/presentation/sign_in_page.dart';
import 'package:soulee/src/features/auth/presentation/select_account_type_page.dart';
import 'package:soulee/src/features/auth/presentation/sign_up_page.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';
import 'package:soulee/src/features/feed/presentation/feed_page.dart';
import 'package:soulee/src/features/feed/presentation/post_details_page.dart';
import 'package:soulee/src/features/onboarding/on_boarding_page.dart';

final router = GoRouter(
  initialLocation: '/',

  routes: [
    //onbording
    GoRoute(
      name: OnBoardingPage.route,
      path: '/${OnBoardingPage.route}',
      builder: (context, state) => OnBoardingPage(),
    ),
    // GoRoute(name: SplashPage.route, path: '/', builder: (context, state) => SplashPage()),
    GoRoute(
      name: GetStarted.route,
      path: '/',
      builder: (context, state) => GetStarted(),
    ),
    //auth
    GoRoute(
      name: SigninPage.route,
      path: '/${SigninPage.route}',
      builder: (context, state) => SigninPage(),
    ),
    GoRoute(
      name: SignUpPage.route,
      path: '/${SignUpPage.route}',
      builder: (context, state) {
        return SignUpPage(userType: state.extra as UserType);
      },
    ),
    GoRoute(
      name: CreateProfilePage.route,
      path: '/${CreateProfilePage.route}',
      builder: (context, state) {
        final record =
            state.extra
                as ({
                  String name,
                  String email,
                  String phoneNumber,
                  String? dob,
                  String? gender,
                  String? ownerName,
                  String? professional,
                  String? designation,
                  UserType userType,
                });

        return CreateProfilePage(
          name: record.name,
          email: record.email,
          phoneNumber: record.phoneNumber,
          dob: record.dob ?? '',
          gender: record.gender ?? 'Male',
          ownerName: record.ownerName ?? '',
          professional: record.professional ?? '',
          designation: record.designation ?? '',
          userType: record.userType,
        );
      },
    ),
    GoRoute(
      name: ResetPasswordPage.route,
      path: '/${ResetPasswordPage.route}',
      builder: (context, state) {
        return ResetPasswordPage();
      },
    ),
    GoRoute(
      name: RestPasswordEmailSuccessPage.route,
      path: '/${RestPasswordEmailSuccessPage.route}',
      builder: (context, state) {
        return RestPasswordEmailSuccessPage();
      },
    ),
    GoRoute(
      name: EmailVerificationPage.route,
      path: '/${EmailVerificationPage.route}',
      builder: (context, state) {
        return EmailVerificationPage();
      },
    ),
    GoRoute(
      name: AccountTypePage.route,
      path: '/${AccountTypePage.route}',
      builder: (context, state) {
        return AccountTypePage();
      },
    ),
    GoRoute(
      name: FeedPage.route,
      path: '/${FeedPage.route}',
      builder: (context, state) => FeedPage(),
    ),
    //wrappers
    GoRoute(
      name: NavWrapperPage.route,
      path: '/${NavWrapperPage.route}',
      builder: (context, state) => NavWrapperPage(),
    ),
    // GoRoute(name: ChatroomView.route, path: '/${ChatroomView.route}', builder: (context, state) => ChatroomView()),
    // GoRoute(
    //   name: ChatListPage.route,
    //   path: '/${ChatListPage.route}',
    //   builder: (context, state) => ChatListPage(),),
    // GoRoute(name: ChatroomView.route, path: '/${ChatroomView.route}', builder: (context, state) => ChatroomView()),
    GoRoute(
      name: ChatPage.route,
      path: '/${ChatPage.route}',
      builder: (context, state) {
        final record =
            state.extra
                as ({String name, String id, String imageUrl, String userId});

        return ChatPage(
          id: record.id,
          imageUrl: record.imageUrl,
          name: record.name,
          userId: record.userId,
        );
      },
    ),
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
    GoRoute(
      name: SelectAccountTypePage.route,
      path: '/${SelectAccountTypePage.route}',
      builder: (context, state) {
        return SelectAccountTypePage();
      },
    ),
    GoRoute(
      name: ProfilePage.route,
      path: '/${ProfilePage.route}',
      builder: (context, state) {
        return ProfilePage();
      },
    ),
    GoRoute(
      name: SearchPage.route,
      path: '/${SearchPage.route}',
      builder: (context, state) {
        return SearchPage();
      },
    ),
    GoRoute(
      name: CallScreen.route,
      path: '/${CallScreen.route}',
      builder: (context, state) {
        final record =
            state.extra
                as ({
                  String callId,
                  bool isCaller,
                  bool isVideoCall,
                  String localId,
                  String remoteId,
                });
        return CallScreen(
          callId: record.callId,
          isCaller: record.isCaller,
          isVideoCall: record.isVideoCall,
          localId: record.localId,
          remoteId: record.remoteId,
        );
      },
    ),
  ],
);
