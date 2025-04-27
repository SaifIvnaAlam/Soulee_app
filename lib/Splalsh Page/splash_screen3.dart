import 'package:flutter/material.dart';
import 'package:soulee/Home%20Page/home_page.dart';
import 'package:soulee/Home%20Page/home_page2.dart';
import 'package:soulee/Home%20Page/main_wrapper_page.dart';
import 'package:soulee/Log%20in%20Page/get_started.dart';

class SplashScreen3 extends StatelessWidget {
  const SplashScreen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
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
            ),
          ),

          // Main content
          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(height: 40), // Adds spacing below wave

                // Illustration
                Image.asset(
                  'assets/images/connecthand1.png',
                  height: 231.79,
                  width: 236,
                ),

                // Tagline
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Text(
                    "A Platform where people\nconnects each others.",
                    style: const TextStyle(
                      fontSize: 17,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF898989),
                      height: 1.29,
                      letterSpacing: -0.41,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                // Page indicator
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      margin: EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9D9D9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    Container(
                      width: 8,
                      height: 8,
                      margin: EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9D9D9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    Container(
                      width: 20,
                      height: 8,
                      margin: EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF675C),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ],
                ),

                // Buttons row
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24.0,
                    vertical: 24.0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          "Back",
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: 'Poppins',
                            color: Color(0xFF898989),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => HomePage()),
                          );

                          // Navigate to next screen
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFFF675C),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 14,
                          ),
                          elevation: 4,
                          shadowColor: Color(0xFFFF675C).withOpacity(0.4),
                        ),
                        child: const Text(
                          "Get Started",
                          style: TextStyle(
                            color: Color(0xFFFAFAFA),
                            fontFamily: 'Poppins',
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Page dot widget
  Widget _dot({required bool active}) {
    return Container(
      width: active ? 12 : 8,
      height: 8,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: active ? Color(0xFFFF675C) : Color(0xFFD9D9D9),
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}
