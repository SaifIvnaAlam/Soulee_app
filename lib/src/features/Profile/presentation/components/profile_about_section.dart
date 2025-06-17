import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/Profile/domain/models/about_item_model.dart';

class ProfileAboutSection extends StatefulWidget {
  final String title;
  final List<List<AboutItem>> items;

  const ProfileAboutSection({super.key, required this.title, required this.items});

  @override
  State<ProfileAboutSection> createState() => _ProfileAboutSectionState();
}

class _ProfileAboutSectionState extends State<ProfileAboutSection> {
  bool isExpanded = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        GestureDetector(
          onTap: () => setState(() => isExpanded = !isExpanded),
          child: Row(
            children: [
              Text(
                widget.title,
                style: TextStyle(color: AppColors.primaryColor, fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(width: 4),
              Icon(isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down, color: AppColors.black),
            ],
          ),
        ),
        const SizedBox(height: 8),

        // Content Box (only shown if expanded)
        if (isExpanded)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(top: 6),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.gray),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children:
                  widget.items.map((row) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        children:
                            row.map((item) {
                              return Expanded(
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      item.svgAsset,
                                      width: 24,
                                      height: 24,
                                      color: AppColors.primaryColor,
                                    ),
                                    const SizedBox(width: 8),
                                    Flexible(
                                      child: Text(
                                        item.text,
                                        style: TextStyle(fontSize: 15, color: AppColors.black),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                      ),
                    );
                  }).toList(),
            ),
          ),
      ],
    );
  }
}
