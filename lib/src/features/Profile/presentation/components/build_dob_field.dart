import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:soulee/src/core/utility/app_colors.dart';

class BuildDobField extends StatefulWidget {
  const BuildDobField({super.key, required this.isEditingPersonal, this.selectedDOB});

  final bool isEditingPersonal;
  final DateTime? selectedDOB;

  @override
  State<BuildDobField> createState() => _BuildDobFieldState();
}

class _BuildDobFieldState extends State<BuildDobField> {
  DateTime? _selectedDOB;

  @override
  void initState() {
    super.initState();
    _selectedDOB = widget.selectedDOB;
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDOB ?? DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedDOB = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final formattedDate = _selectedDOB != null ? DateFormat('yyyy-MM-dd').format(_selectedDOB!) : 'Select date';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Date of Birth", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 6),
        TextField(
          controller: TextEditingController(text: formattedDate),
          readOnly: true,
          onTap: widget.isEditingPersonal ? _pickDate : null,
          decoration: InputDecoration(
            suffixIcon:
                widget.isEditingPersonal
                    ? IconButton(icon: const Icon(Icons.calendar_today), onPressed: _pickDate)
                    : null,
            filled: true,
            fillColor: Colors.grey.shade200,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.black),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.primaryColor),
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
