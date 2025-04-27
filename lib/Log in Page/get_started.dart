import 'package:flutter/material.dart';
import 'package:soulee/Log%20in%20Page/log_in.dart';

class GetStarted extends StatelessWidget {
  const GetStarted({super.key});

  static const Color primaryColor = Color(0xFFFF675C);
  static const Color secondaryTextColor = Color(0xFF898989);
  static const double topContentOffset = 0.4;
  static const EdgeInsets horizontalPadding = EdgeInsets.symmetric(horizontal: 26);

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: primaryColor,
      body: SafeArea(
        child: Stack(
          children: [
            // White bottom container with rounded top corners
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: screenHeight * 0.7,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                ),
              ),
            ),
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
                      height: 48,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 25),
                    const Text(
                      'The best app for connects with your knots.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: secondaryTextColor,
                        fontSize: 20,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.41,
                      ),
                    ),
                    const SizedBox(height: 80),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => LogIn()),
                            );

                            // Navigate to next screen

                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 15),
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
                      onTap: () => Navigator.pushNamed(context, '/signup'),
                      child: const Text(
                        'Create an account',
                        style: TextStyle(
                          color: Color(0xFF131313),
                          fontSize: 14,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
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
    );
  }
}
