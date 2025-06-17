import 'package:flutter/material.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/features/Profile/presentation/components/update_insight_sheet.dart';
import 'package:soulee/src/features/Profile/presentation/profile_page.dart';

class InsightSection extends StatelessWidget {
  const InsightSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
                builder: (context) => UpdateInsightSheet(insight: ''),
              );
            },

            child: Text("Insight", style: AppTextStyles.primaryColorTitleStyle.copyWith(fontSize: 18)),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              ProfilePage.insight,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 26, color: AppColors.primaryColor),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
