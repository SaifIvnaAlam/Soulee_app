import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soulee/src/features/Profile/notification_page_1.dart';

class AdditionalPage extends StatelessWidget {
  const AdditionalPage({super.key});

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

              // Additional options
              _buildSettingItem('assets/images/theme.png', "Theme", () {
                // Navigate to Theme
              }),
              _buildSettingItem('assets/images/mediacontrol.png', "Media Control", () {
                // Navigate to Media Control
              }),
              _buildSettingItem('assets/images/memories.png', "Memories", () {
                // Navigate to Memories
              }),
              _buildSettingItem('assets/images/seedefaultpage.png', "See Default Page", () {
                // Navigate to Default Page
              }),
              _buildSettingItem('assets/images/notificationline.png', "Notification", () {
                Get.to(()=>const NotificationPage1());       // Navigate to Notification
              }),
            ],
          ),
        ),
      ),
    );
  }
}
