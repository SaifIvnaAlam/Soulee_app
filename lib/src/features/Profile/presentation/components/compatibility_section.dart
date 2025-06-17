import 'package:flutter/material.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';

class CompatibilitySection extends StatelessWidget {
  const CompatibilitySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Compatibility", style: AppTextStyles.switchTitle.copyWith(fontSize: 14)),
        Text(" •••• ", style: TextStyle(fontSize: 18, color: Colors.indigo)),
        Text("35%", style: AppTextStyles.switchTitle.copyWith(fontSize: 14)),
      ],
    );
  }
}
