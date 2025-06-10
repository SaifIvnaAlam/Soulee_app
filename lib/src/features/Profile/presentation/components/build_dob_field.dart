import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // For date formatting
import 'package:soulee/src/core/utility/app_colors.dart';

class BuildDobField extends StatelessWidget {
  final bool isEditingPersonal;
  final DateTime? initialDate;
  final ValueChanged<DateTime?> onDateChanged;

  const BuildDobField({super.key, required this.isEditingPersonal, this.initialDate, required this.onDateChanged});

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != initialDate) {
      onDateChanged(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isEditingPersonal ? () => _selectDate(context) : null,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: "Date of Birth",
          prefixIcon: Icon(Icons.calendar_today_outlined, color: AppColors.primaryColor),
          border: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray.withOpacity(0.5))),
          enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.gray.withOpacity(0.5))),
          focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.primaryColor)),
          suffixIcon: isEditingPersonal ? Icon(Icons.arrow_drop_down, color: AppColors.primaryColor) : null,
        ),
        child: Text(
          initialDate != null ? DateFormat('dd MMMM, yyyy').format(initialDate!) : 'Select Date',
          style: TextStyle(
            color: isEditingPersonal || initialDate != null ? AppColors.black : AppColors.gray,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
