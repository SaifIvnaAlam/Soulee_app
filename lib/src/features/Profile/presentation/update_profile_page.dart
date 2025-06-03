import 'package:flutter/material.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/features/Profile/presentation/components/build_dob_field.dart';
import 'package:soulee/src/features/Profile/presentation/components/build_gender_dropdown.dart';
import 'package:soulee/src/features/Profile/presentation/components/build_text_field.dart';

class UpdateProfilePage extends StatefulWidget {
  const UpdateProfilePage({super.key});

  static const route = "edit_profile_page";
  @override
  State<UpdateProfilePage> createState() => _UpdateProfilePageState();
}

class _UpdateProfilePageState extends State<UpdateProfilePage> {
  bool isEditingPersonal = false;
  bool isEditingWork = false;

  // Controllers and state
  // TODO: use real data from database
  final TextEditingController nameController = TextEditingController(text: "Musarrat Tabassum");
  final TextEditingController bioController = TextEditingController(text: "Creative thinker and problem solver");
  final TextEditingController phoneController = TextEditingController(text: "+034893733");
  final TextEditingController collegeController = TextEditingController(
    text: "National University of Computer & Emerging Sciences",
  );
  final TextEditingController locationController = TextEditingController(text: "Islamabad, Pakistan");

  String selectedGender = 'Female';
  DateTime? selectedDOB;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back Button
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.arrow_back_ios_new, color: AppColors.primaryColor),
                ),
              ),
              const SizedBox(height: 20),

              // Personal Information Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Personal Information", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  IconButton(
                    onPressed: () => setState(() => isEditingPersonal = !isEditingPersonal),
                    icon: Icon(isEditingPersonal ? Icons.check : Icons.edit, color: AppColors.primaryColor),
                  ),
                ],
              ),
              BuildTextField(label: "Name", controller: nameController, readOnly: !isEditingPersonal),
              BuildTextField(label: "Bio", controller: bioController, readOnly: !isEditingPersonal),
              BuildDobField(isEditingPersonal: isEditingPersonal),
              BuildGenderDropdown(isEditingPersonal: isEditingPersonal, selectedGender: selectedGender),
              BuildTextField(
                icon: Icons.phone_outlined,
                label: "Phone",
                controller: phoneController,
                readOnly: !isEditingPersonal,
              ),

              const SizedBox(height: 30),

              // Work & Education Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Work & Education", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  IconButton(
                    onPressed: () => setState(() => isEditingWork = !isEditingWork),
                    icon: Icon(isEditingWork ? Icons.check : Icons.edit, color: AppColors.primaryColor),
                  ),
                ],
              ),
              BuildTextField(label: "College Name", controller: collegeController, readOnly: !isEditingWork),
              BuildTextField(label: "Location", controller: locationController, readOnly: !isEditingWork),

              const SizedBox(height: 40),

              // Update Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Save logic here
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Profile updated!")));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Text("Update", style: AppTextStyles.buttonText),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
