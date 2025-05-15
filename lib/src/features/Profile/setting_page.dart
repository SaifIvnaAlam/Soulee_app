import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soulee/src/features/Profile/additional_page.dart';
import 'package:soulee/src/features/Profile/edit_profile_page.dart';
import 'appearance_page.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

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

              // Settings options
              _buildSettingItem('assets/images/user.png', "User", () {
                Get.to(()=> const EditProfilePage());    // Navigate to Edit Profile Page
              }),
              _buildSettingItem('assets/images/appearnce.png', "Appearance", () {
                Get.to(() => const AppearancePage());   // Navigate to Appearance Page
              }),
              _buildSettingItem('assets/images/additional1.png', "Additional", () {
                Get.to(()=> const AdditionalPage());   // Navigate to Additional Page

              }),
              _buildSettingItem('assets/images/account.png', "Account", () {
                // Navigate to Account settings
              }),
            ],
          ),
        ),
      ),
    );
  }
}
