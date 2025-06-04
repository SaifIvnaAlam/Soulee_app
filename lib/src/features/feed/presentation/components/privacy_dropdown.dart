import 'package:flutter/material.dart';

class PrivacyDropdown extends StatefulWidget {
  @override
  _PrivacyDropdownState createState() => _PrivacyDropdownState();
}

class _PrivacyDropdownState extends State<PrivacyDropdown> {
  String _selectedOption = 'Public';

  final Map<String, IconData> _privacyIcons = {'Public': Icons.public, 'Friends': Icons.group, 'Private': Icons.lock};

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(12)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedOption,
          icon: const Icon(Icons.arrow_drop_down), // Suffix icon
          items:
              _privacyIcons.keys.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Row(children: [Icon(_privacyIcons[value], size: 20), const SizedBox(width: 8), Text(value)]),
                );
              }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              _selectedOption = newValue!;
            });
          },
        ),
      ),
    );
  }
}
