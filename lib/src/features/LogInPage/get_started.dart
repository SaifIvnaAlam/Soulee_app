import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:soulee/src/features/NavPage/view/nav_wrapper_page.dart';
import 'package:soulee/src/features/auth/application/auth_status_cubit/auth_status_cubit.dart';

import 'package:soulee/src/features/auth/presentation/sign_in_page.dart';
import 'package:soulee/src/features/auth/presentation/sign_up_page.dart';
import 'package:soulee/src/features/feed/presentation/feed_page.dart';


class GetStarted extends StatelessWidget {
  const GetStarted({super.key});

  static const Color primaryColor = Color(0xFFFF675C);
  static const Color secondaryTextColor = Color(0xFF898989);
  static const Color textColor = Color(0xFF131313);
  static const double topContentOffset = 0.35;
  static const EdgeInsets horizontalPadding = EdgeInsets.symmetric(horizontal: 32);

static String route = 'get_started_page';
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocListener<AuthStatusCubit, AuthStatusState>(
        listener:(context, state){
          state.map(
            initial: (_) {},
            authenticated: (_) {
              context.goNamed(NavWrapperPage.route);
            },
            unauthenticated: (_) {},
          );
        },
        child: Stack(
            children: [
              // Background color
              Container(color: Colors.white),
          
              // Top red wave background
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Image.asset(
                  'assets/images/wave.png',
                  fit: BoxFit.cover,
                  width: double.infinity,
                  alignment: Alignment.topCenter,
                ),
              ),
          
              // Main content
              SafeArea(
                child: Stack(
                  children: [
                    // Back arrow icon
                    Positioned(
                      left: 16,
                      top: 16,
                      child: IconButton(
                        icon: const Icon(Icons.navigate_before, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
          
                    // Main content
                    Positioned(
                      top: screenHeight * topContentOffset,
                      left: 0,
                      right: 0,
                      child: Padding(
                        padding: horizontalPadding,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              'assets/images/soulee.png',
                              height: 72,
                              fit: BoxFit.contain,
                            ),
                            const SizedBox(height: 32),
                            const Text(
                              'The best app for connects with your knots.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: secondaryTextColor,
                                fontSize: 22,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                                height: 1.3,
                                letterSpacing: -0.41,
                              ),
                            ),
                            const SizedBox(height: 64),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () {
                                  context.goNamed(SigninPage.route);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primaryColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 18),
                                  elevation: 2,
                                  shadowColor: primaryColor.withOpacity(0.3),
                                ),
                                child: const Text(
                                  'Sign in',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 15),
                            GestureDetector(
                              onTap: () {
                                context.pushNamed(SignUpPage.route);
                              },
                              child: const Text(
                                'Create an account',
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 15,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
      ),
    );
  }
}
