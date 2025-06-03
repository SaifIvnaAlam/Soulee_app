import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/features/auth/application/auth_status_cubit/auth_status_cubit.dart';
import 'package:soulee/src/sandbox/call_test.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  static const String route = 'splash_page';

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  Widget build(BuildContext context) {
    context.read<AuthStatusCubit>().checkAuthStatus();
    return BlocListener<AuthStatusCubit, AuthStatusState>(
      listener: (context, state) {
        state.map(
          initial: (_) {},
          firstTime: (_) => context.goNamed(WelcomePage.route),
          authenticated: (_) => context.goNamed(NavWrapperPage.route),
          // authenticated: (_) => context.goNamed(WebRTCTestPage.route),
          unauthenticated: (_) => context.goNamed(GetStarted.route),
        );
      },
      child: Scaffold(backgroundColor: Colors.white, body: Center(child: Image.asset('assets/images/wave.png'))),
    );
  }
}
