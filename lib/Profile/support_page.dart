import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SupportPage extends StatelessWidget {
  const SupportPage({super.key});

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

              // Support options
              _buildSettingItem('assets/images/reportaperson.png', "Report a Person", () {
                // Navigate to Report a Person
              }),
              _buildSettingItem('assets/images/reportbusiness.png', "Report Business", () {
                // Navigate to Report Business
              }),
              _buildSettingItem('assets/images/reportbug.png', "Report Bug", () {
                // Navigate to Report Bug
              }),
              _buildSettingItem('assets/images/Customer Support.png', "Customer Support", () {
                // Navigate to Customer Support
              }),
            ],
          ),
        ),
      ),
    );
  }
}
