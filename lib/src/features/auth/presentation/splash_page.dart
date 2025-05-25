import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:soulee/src/features/LogInPage/get_started.dart';
import 'package:soulee/src/features/auth/application/auth_status_cubit/auth_status_cubit.dart';
import 'package:soulee/src/features/feed/presentation/feed_page.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  static const String route = 'splash_page';
  @override
  Widget build(BuildContext context) {
    context.read<AuthStatusCubit>().checkAuthStatus();
    return BlocListener<AuthStatusCubit, AuthStatusState>(
      listener: (context, state) {
        state.map(
          initial: (_) {},
          authenticated: (_) {
            debugPrint("Authenticated: navigating to FeedPage");

            context.pushReplacement(FeedPage.route);
          },

          unauthenticated: (_) {
            debugPrint("Unauthenticated: navigating to GetStarted");

            context.pushReplacement(GetStarted.route);
          },
        );
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [const SizedBox(height: 20), const CircularProgressIndicator()],
          ),
        ),
      ),
    );
  }
}
