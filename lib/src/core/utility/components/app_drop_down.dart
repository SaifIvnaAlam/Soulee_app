import 'package:flutter/material.dart';

class AppDropDown extends StatelessWidget {
  const AppDropDown({
    super.key,
    required this.value,
    this.hintText = 'Select an option',
    this.validator,
    required this.onChanged,
    required this.items,
    this.bgColor = Colors.white,
    this.iconSize = 15.0,
    this.padding,
  });

  final dynamic value;
  final String hintText;
  final String? Function(dynamic)? validator;
  final void Function(dynamic)? onChanged;
  final List<DropdownMenuItem<dynamic>>? items;
  final EdgeInsetsGeometry? padding;
  final Color bgColor;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        border: Border.all(color: Colors.grey.shade50, width: 1.25),
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton(
          padding: padding ?? EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          value: value,
          hint: FittedBox(child: Text(hintText)),
          dropdownColor: Colors.white,
          icon: Icon(Icons.keyboard_arrow_down, size: iconSize),
          isExpanded: true,
          // decoration: const InputDecoration(hintText: ''),
          // validator: validator,
          onChanged: onChanged,
          items: items,
        ),
      ),
    );
  }
}
