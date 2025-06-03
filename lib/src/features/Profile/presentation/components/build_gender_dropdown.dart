import 'package:flutter/material.dart';
import 'package:soulee/src/core/utility/app_colors.dart';

class BuildGenderDropdown extends StatefulWidget {
  const BuildGenderDropdown({super.key, required this.isEditingPersonal, required this.selectedGender});

  final bool isEditingPersonal;
  final String selectedGender;

  @override
  State<BuildGenderDropdown> createState() => _BuildGenderDropdownState();
}

class _BuildGenderDropdownState extends State<BuildGenderDropdown> {
  late String selectedGender;

  @override
  void initState() {
    super.initState();
    selectedGender = widget.selectedGender;
  }

  @override
  Widget build(BuildContext context) {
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
                widget.isEditingPersonal
                    ? (String? newValue) {
                      if (newValue != null) {
                        setState(() {
                          selectedGender = newValue;
                        });
                      }
                    }
                    : null,
            items:
                [
                  'Male',
                  'Female',
                  'Other',
                ].map((gender) => DropdownMenuItem(value: gender, child: Text(gender))).toList(),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
