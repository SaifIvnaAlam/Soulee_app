import 'package:flutter/material.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/features/Profile/infrastructure/profile_repository.dart';
import 'package:soulee/src/features/Profile/presentation/components/tab_button.dart';

class CompatibilityAndKnotRequestBtn extends StatelessWidget {
  const CompatibilityAndKnotRequestBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 10,
        children: [
          tabButton(
            ProfilePage.increaseCompatibility,
            isActive: ProfilePage.canIncreaseCompatibility,
            onTap: () async {
              await ProfileRepository().updateInsight('');
            },
          ),
          tabButton(ProfilePage.sendCustomKnotRequest, isActive: ProfilePage.canSendCustomKnotRequest, onTap: () {}),
        ],
      ),
    );
  }
}
