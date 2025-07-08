import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_button.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/memories/presentation/components/text_icon_button.dart';

class MemoriesImageEditorPage extends StatelessWidget {
  static const String route = 'memories_image_editor_page';
  const MemoriesImageEditorPage({super.key, required this.imagePath});

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SizedBox(
        child: Stack(
          children: [
            Image.file(
              File(imagePath),
              fit: BoxFit.fitWidth,
              height: double.infinity,
              width: double.infinity,
              errorBuilder: (_, _, _) => Image.asset('assets/images/mediacontrol.png'),
            ),
            _buildOptions(context),
          ],
        ),
      ),
    );
  }

  SafeArea _buildOptions(BuildContext context) => SafeArea(
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(
              onPressed: context.pop,
              icon: DecoratedBox(
                decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.10)),
                child: Padding(padding: const EdgeInsets.all(8.0), child: Icon(Icons.close, color: Colors.white)),
              ),
            ),
            Column(
              spacing: 16.h,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                TextIconButton(text: 'Sticker', iconPath: Assets.stickerSvg),
                TextIconButton(text: 'Radio', iconPath: Assets.radioSvg),
                TextIconButton(text: 'Music', iconPath: Assets.musicSvg),
                TextIconButton(text: 'Bind', iconPath: Assets.bindSvg),
                TextIconButton(text: 'Tag', iconPath: Assets.tagIconSvg),
                TextIconButton(text: 'Edit', iconPath: Assets.editSvg),
              ],
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(
              onPressed: () {},
              icon: DecoratedBox(
                decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.10)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(Icons.settings_outlined, color: Colors.white),
                ),
              ),
            ),
            AppButton(
              onTap: () {
                //TODO
              },
              label: 'Share',
            ),
          ],
        ),
      ],
    ),
  );
}
