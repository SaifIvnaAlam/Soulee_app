import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_button.dart';
import 'package:soulee/src/core/utility/assets.dart';
import 'package:soulee/src/features/memories/application/create_memories_cubit/create_memories_cubit.dart';
import 'package:soulee/src/features/memories/presentation/components/text_icon_button.dart';

class CreateMemoryPage extends StatefulWidget {
  static const String route = 'create_memory_page';
  const CreateMemoryPage({super.key, required this.imagePath});

  final String imagePath;

  @override
  State<CreateMemoryPage> createState() => _CreateMemoryPageState();
}

class _CreateMemoryPageState extends State<CreateMemoryPage> {
  void _publishMemory() {
    // if (!_canPost) return;

    context.read<CreateMemoriesCubit>().createMemory(
      attachments: [File(widget.imagePath)],
      tags: [],
      // privacy: _selectedPrivacy, //TODO
    );

    if (context.canPop()) {
      context.pop();
    } else {
      context.goNamed(NavWrapperPage.route);
    }
  }

  bool _isOptionsVisible = true;
  _toggleOptionsVisible() {
    setState(() {
      _isOptionsVisible = !_isOptionsVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          GestureDetector(
            onTap: _toggleOptionsVisible,
            child: Image.file(
              File(widget.imagePath),
              fit: BoxFit.fitWidth,
              height: double.infinity,
              width: double.infinity,
              errorBuilder: (_, _, _) => Image.asset('assets/images/mediacontrol.png'),
            ),
          ),
          AnimatedOpacity(
            duration: Durations.medium1,
            opacity: _isOptionsVisible ? 1 : 0,
            child: _buildOptions(context),
          ),
        ],
      ),
    );
  }

  SafeArea _buildOptions(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
              AppButton(onTap: _publishMemory, label: 'Share'),
            ],
          ),
        ],
      ),
    ),
  );
}
