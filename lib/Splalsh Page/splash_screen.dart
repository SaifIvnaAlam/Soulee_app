import 'package:flutter/material.dart';
import 'package:soulee/Home%20Page/main_wrapper_page.dart';
import 'package:soulee/Log%20in%20Page/log_in.dart';
import 'package:soulee/Splalsh%20Page/splash_screen1.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
          Container(color: Colors.white),

          // Top wave image positioned at top of screen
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

          // Content
          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Logo under the wave
                Padding(
                  padding: const EdgeInsets.only(top: 150.0),
                  child: Image.asset(
                    'assets/images/soulee.png', // Soulee logo
                    height: 60,
                  ),
                ),

                // Handshake image
                Image.asset(
                  'assets/images/hand.png',
                  height: 275.70,
                  fit: BoxFit.fill,
                ),

                // Tagline
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    "Find your desired knots.",
                    style: TextStyle(
                      fontSize: 17,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      height: 1.29,
                      letterSpacing: -0.41,
                      color: const Color(0xFF898989),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                // Skip and Arrow buttons
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20.0, vertical: 24.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => LogIn()),
                          );

                          // Skip logic
                        },
                        child: Text(
                          "Skip",
                          style: TextStyle(
                            color: const Color(0xFF898989),
                            fontSize: 16,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => SplashScreen1()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          shape: CircleBorder(),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 40, vertical: 15),
                          backgroundColor: const Color(0xFFFF675C),
                        ),
                        child: Icon(Icons.navigate_next, color: Colors.white),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
