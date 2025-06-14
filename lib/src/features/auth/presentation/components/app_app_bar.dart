import 'package:flutter/material.dart';
import 'package:soulee/src/core/utility/app_text_style.dart';
import 'package:soulee/src/features/auth/presentation/components/app_back_button.dart';

class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AppAppBar({super.key, required this.title, this.actions});

  final String title;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      // leading: AppBackButton(isSwapColor: true),
      automaticallyImplyLeading: false,
      title: Row(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 18,
        children: [
          AppBackButton(),
          Text(title, style: AppTextStyles.appBarTitle),
          // SizedBox.shrink(),
        ],
      ),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(56);
}
