// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class BottomTabSection extends StatefulWidget {
  BottomTabSection({Key? key, required this.selectedCategory, required this.categories}) : super(key: key);

  int selectedCategory = 0;
  final List<String> categories;

  @override
  State<BottomTabSection> createState() => _BottomTabSectionState();
}

class _BottomTabSectionState extends State<BottomTabSection> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(widget.categories.length, (index) {
            final isSelected = widget.selectedCategory == index;
            return Padding(
              padding: const EdgeInsets.only(right: 12),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    widget.selectedCategory = index;
                  });
                },
                child: Text(
                  widget.categories[index],
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.red : Colors.grey,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
