import 'package:flutter/material.dart';

class ReelVideoPage extends StatelessWidget {
  const ReelVideoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.hourglass_empty, size: 48, color: Colors.grey),
                SizedBox(height: 12),
                Text("Coming Soon", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: Colors.grey,
                  )),
                SizedBox(height: 6),
                Text(
                  "Good things take time.",
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
