import 'package:flutter/material.dart';

class AffiliationItem extends StatelessWidget {
  final String title;
  final String imagePath;

  const AffiliationItem({super.key, required this.title, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: Image.asset(imagePath, width: 80, height: 80, fit: BoxFit.cover),
        ),
        const SizedBox(height: 4),
        const Text("WOLF", style: TextStyle(fontSize: 12)),
      ],
    );
  }
}