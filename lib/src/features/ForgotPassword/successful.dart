import 'package:flutter/material.dart';
import 'package:soulee/src/features/auth/presentation/log_in.dart';



class Successful extends StatelessWidget {
  const Successful({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFFFF675C);
    const TextStyle titleStyle = TextStyle(
      color: Color(0xFF131313),
      fontSize: 18,
      fontFamily: 'Poppins',
      fontWeight: FontWeight.w600,
    );
    const TextStyle subtitleStyle = TextStyle(
      color: Color(0xFF898989),
      fontSize: 14,
      fontFamily: 'Poppins',
      fontWeight: FontWeight.w400,
    );
    const TextStyle buttonTextStyle = TextStyle(
      color: Colors.white,
      fontSize: 16,
      fontFamily: 'Poppins',
      fontWeight: FontWeight.w600,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Back button
            Padding(
              padding: const EdgeInsets.only(left: 24, top: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      color: primaryColor,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.navigate_before,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ),

            // Main success content
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  // Green success circle with check icon
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Color(0xFF4CAF50),
                    child: Icon(Icons.check, color: Colors.white, size: 40),
                  ),
                  SizedBox(height: 25),

                  Text('Successful', style: titleStyle),
                  SizedBox(height: 5),

                  Text(
                    'Congratulations! Your password has\nbeen changed. Click continue to login.',
                    textAlign: TextAlign.center,
                    style: subtitleStyle,
                  ),
                ],
              ),
            ),

            // Continue button
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
              child: GestureDetector(
                onTap: () {
                  // TODO: Add logic before navigating (e.g., clear fields, analytics)

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) =>  LogInPage()),
                  );
                },
                child: Container(
                  height: 54,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x0C000000),
                        blurRadius: 15,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text('Continue', style: buttonTextStyle),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
