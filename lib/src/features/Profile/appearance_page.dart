import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soulee/src/features/Profile/app_info_page.dart';
import 'package:soulee/src/features/Profile/language_selection_page.dart';
import 'package:soulee/src/features/Profile/presentation/profile_page.dart';

class AppearancePage extends StatelessWidget {
  const AppearancePage({super.key});

  Widget _buildSettingItem(String imagePath, String title, VoidCallback onTap) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      color: Colors.grey.shade200,
      child: ListTile(
        leading: Image.asset(imagePath, width: 24, height: 24),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back button
              Row(
                children: [
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.arrow_back_ios_new, color: Colors.red),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Appearance options
              _buildSettingItem('assets/images/appstore.png', "App", () {
                Get.to(()=>const AppInfoPage()); // Navigate to App Info Page
              }),
              _buildSettingItem('assets/images/user.png', "Profile", () {
                Get.to(()=>const ProfilePage()); // Navigate to Profile
              }),
              _buildSettingItem('assets/images/appearnce.png', "Language", () {
                Get.to(()=> const LanguageSelectionPage()); // Navigate to Language Selection Page
              }),
            ],
          ),
        ),
      ),
    );
  }
}
