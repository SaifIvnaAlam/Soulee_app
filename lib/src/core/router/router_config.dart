import 'package:soulee/src/core/router/app_router_imports.dart';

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
    //Chat
    GoRoute(
      name: SearchPage.route,
      path: '/${SearchPage.route}',
      builder: (context, state) {
        return SearchPage();
      },
    ),
    GoRoute(
      name: ChatPage.route,
      path: '/${ChatPage.route}',
      builder: (context, state) {
        final record = state.extra as ({String name, String id, String imageUrl, String userId});

        return ChatPage(id: record.id, imageUrl: record.imageUrl, name: record.name, userId: record.userId, );
      },
    ),
    GoRoute(
      name: ChatListPage.route,
      path: '/${ChatListPage.route}',
      builder: (context, state) {
        return ChatListPage();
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
