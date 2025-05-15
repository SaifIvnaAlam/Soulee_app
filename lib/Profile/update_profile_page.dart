import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UpdateProfilePage extends StatelessWidget {
  const UpdateProfilePage({super.key});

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

              // Profile Image with Camera Icon
              Stack(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage("assets/images/cat.png"), // Replace with actual path
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: Icon(
                        Icons.camera_alt,
                        color: Color(0xFFFF675C),
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),



              const SizedBox(height: 30),

              // Name Field
              _buildTextField(
                icon: Icons.person_outline,
                hintText: "Musarrat Tabassum",
                label: "Name",
              ),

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
                    // Handle update
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF675C),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text(
                    "Update",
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
