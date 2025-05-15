import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soulee/src/features/Profile/update_profile_page.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  Widget _buildTextField({
    required IconData icon,
    required String hintText,
    required String label,
    bool readOnly = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 6),
        TextField(
          readOnly: readOnly,
          decoration: InputDecoration(
            prefixIcon: Icon(icon),
            hintText: hintText,
            filled: true,
            fillColor: Colors.grey.shade200,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.black),
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Back Button
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  onPressed: () => Get.back(),
                  icon: const Icon(Icons.arrow_back_ios_new, color: Colors.red),
                ),
              ),

              const SizedBox(height: 10),

              // Profile Image
              CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage("assets/images/cat.png"), // Replace with actual path
              ),

              const SizedBox(height: 10),

              // Name Display
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.person_outline, size: 18),
                    SizedBox(width: 6),
                    Text("Musarrat Tabassum",
                        style: TextStyle(fontWeight: FontWeight.w500)),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Email Field
              _buildTextField(
                icon: Icons.email_outlined,
                hintText: "soule@gmail.com",
                label: "Email",
              ),

              // Phone Field
              _buildTextField(
                icon: Icons.phone_outlined,
                hintText: "+034893733",
                label: "Phone",
              ),

              const SizedBox(height: 40),

              // Edit Profile Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.to(()=>const UpdateProfilePage());
                    // Handle update
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF675C),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text(
                    "Edit Profile",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
