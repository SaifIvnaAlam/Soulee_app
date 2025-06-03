import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';

class UpdateProfilePage extends StatefulWidget {
  const UpdateProfilePage({super.key});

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

  Widget _buildTextField({
    IconData? icon,
    required String label,
    required TextEditingController controller,
    bool readOnly = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          readOnly: readOnly,
          decoration: InputDecoration(
            prefixIcon: icon != null ? Icon(icon) : null,
            hintText: label,
            filled: true,
            fillColor: AppColors.gray200,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.black),
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildGenderDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Gender", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColors.gray200,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.black),
          ),
          child: DropdownButton<String>(
            value: selectedGender,
            isExpanded: true,
            icon: const Icon(Icons.arrow_drop_down),
            underline: const SizedBox(),
            onChanged:
                isEditingPersonal
                    ? (String? newValue) {
                      setState(() => selectedGender = newValue ?? selectedGender);
                    }
                    : null,
            items:
                ['Male', 'Female', 'Other']
                    .map((gender) => DropdownMenuItem(value: gender, child: Text(gender)))
                    .toList(), // TODO: Make color matching with others
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildDOBField() {
    final formattedDate = selectedDOB != null ? DateFormat('yyyy-MM-dd').format(selectedDOB!) : 'Select date';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Date of Birth", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 6),
        TextField(
          controller: TextEditingController(text: formattedDate),
          readOnly: true,
          onTap:
              isEditingPersonal
                  ? () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: selectedDOB ?? DateTime(2000),
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null) {
                      setState(() => selectedDOB = picked);
                    }
                  }
                  : null,
          decoration: InputDecoration(
            suffixIcon:
                isEditingPersonal
                    ? IconButton(
                      icon: const Icon(Icons.calendar_today),
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: selectedDOB ?? DateTime(2000),
                          firstDate: DateTime(1900),
                          lastDate: DateTime.now(),
                        );
                        if (picked != null) {
                          setState(() => selectedDOB = picked);
                        }
                      },
                    )
                    : null,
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
              _buildTextField(label: "Name", controller: nameController, readOnly: !isEditingPersonal),
              _buildTextField(label: "Bio", controller: bioController, readOnly: !isEditingPersonal),
              _buildDOBField(),
              _buildGenderDropdown(),
              _buildTextField(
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
              _buildTextField(label: "College Name", controller: collegeController, readOnly: !isEditingWork),
              _buildTextField(label: "Location", controller: locationController, readOnly: !isEditingWork),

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
