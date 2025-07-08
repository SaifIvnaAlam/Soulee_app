import 'dart:io';
import 'package:flutter/material.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';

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
            Image.file(File(imagePath), fit: BoxFit.fitWidth, height: double.infinity, width: double.infinity),
            _buildOptions(context),
          ],
        ),
      ),
    );
  }

  SafeArea _buildOptions(BuildContext context) => SafeArea(
    child: Column(
      children: [
        IconButton(
          onPressed: context.pop,
          icon: DecoratedBox(
            decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.15)),
            child: Padding(padding: const EdgeInsets.all(8.0), child: Icon(Icons.close, color: Colors.white)),
          ),
        ),
      ],
    ),
  );
}
