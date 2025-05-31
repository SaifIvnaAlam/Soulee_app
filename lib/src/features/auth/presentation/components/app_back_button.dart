import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:soulee/src/core/utility/app_colors.dart';

class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, this.isSwapColor = false});

  final bool isSwapColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: context.pop,
      borderRadius: BorderRadius.circular(99),
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: !isSwapColor ? AppColors.primaryColor : Colors.white,
        ),
        child: Icon(
          Icons.navigate_before,
          color: !isSwapColor ? Colors.white : AppColors.primaryColor,
          size: 28,
        ),
      ),
    );
  }
}
