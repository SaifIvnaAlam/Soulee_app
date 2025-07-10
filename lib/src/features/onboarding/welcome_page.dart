import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soulee/src/core/helpers/hive_helper.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/features/onboarding/components/language_dropdown.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});
  static const String route = 'welcome_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(
                'assets/images/wave.png',
                fit: BoxFit.cover,
                width: double.infinity,
                alignment: Alignment.topCenter,
              ),
              SafeArea(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset('assets/images/soulee.png', height: 80),
                    Image.asset('assets/images/onboard01.png', width: double.infinity, height: 310, fit: BoxFit.fill),
                    Text(
                      "Find your desired knots.",
                      style: TextStyle(
                        fontSize: 17.sp,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        height: 1.29,
                        letterSpacing: -0.41,
                        color: Colors.black45,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: () async {
                            await HiveHelper.setFirstTimeComplete();
                            context.goNamed(GetStarted.route);
                          },
                          child: Text(
                            "Skip",
                            style: TextStyle(
                              color: const Color(0xFF898989),
                              fontSize: 16.sp,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            context.goNamed(OnBoardingPage.route);
                          },
                          style: ElevatedButton.styleFrom(
                            shape: CircleBorder(),
                            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                            backgroundColor: const Color(0xFFFF675C),
                          ),
                          child: Icon(Icons.navigate_next, color: Colors.white),
                        ),
                      ],
                    ),
                    SizedBox.shrink(),
                  ],
                ),
              ),
            ],
          ),

          // Language selector dropdown
          Positioned(top: 16, right: 16, child: SafeArea(child: LanguageDropdownTopRightCorner())),
        ],
      ),
    );
  }
}
