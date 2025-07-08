import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/app_snackbar.dart';
import 'package:soulee/src/features/feed/presentation/create_audio_page.dart';
import 'package:soulee/src/features/memories/presentation/memories_image_editor_page.dart';

class OptionsFAB extends StatefulWidget {
  const OptionsFAB({super.key});

  @override
  State<OptionsFAB> createState() => _OptionsFABState();
}

class _OptionsFABState extends State<OptionsFAB> {
  double _rotationTurns = 0.0;

  Future<void> _pickMemoriesImage(BuildContext context) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null && context.mounted) {
        context.pushNamed(MemoriesImageEditorPage.route, extra: pickedFile.path);
      } else {
        //
      }
    } catch (e) {
      log('Pick image error: $e');
      AppSnackbar.show(context, message: 'Failed to pick image.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SpeedDial(
      backgroundColor: AppColors.primaryColor,
      activeBackgroundColor: AppColors.primaryColor,
      activeForegroundColor: AppColors.primaryColor,
      spacing: 8,
      spaceBetweenChildren: 8,
      children: [
        SpeedDialChild(
          onTap: () => _pickMemoriesImage(context),
          shape: CircleBorder(),
          child: SvgPicture.asset('assets/icons/memories.svg', height: 30),
          label: 'Memories',
        ),
        // SpeedDialChild(
        //   onTap: () {
        //     ScaffoldMessenger.of(context).showSnackBar(
        //       SnackBar(
        //         content: const Text('Live Stream feature is coming soon!'),
        //         behavior: SnackBarBehavior.floating,
        //         backgroundColor: Colors.black87,
        //         duration: const Duration(seconds: 2),
        //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        //       ),
        //     );
        //   },
        //   shape: CircleBorder(),
        //   child: SvgPicture.asset('assets/icons/stream.svg', height: 30),
        //   label: 'Live Stream',
        // ),
        SpeedDialChild(
          onTap: () => context.pushNamed(CreateAudioPage.route),
          shape: CircleBorder(),
          child: SvgPicture.asset('assets/icons/voice.svg', height: 30),
          label: 'Voice',
        ),
        SpeedDialChild(
          onTap: () => context.pushNamed(CreatePostPage.route),
          shape: CircleBorder(),
          child: SvgPicture.asset('assets/icons/edit.svg', height: 30),
          label: 'Post',
        ),
      ],

      onOpen: () {
        setState(() {
          _rotationTurns = 0.125;
        });
      },
      onClose: () {
        setState(() {
          _rotationTurns = 0.0;
        });
      },
      child: AnimatedRotation(
        duration: Duration(seconds: 1),
        turns: _rotationTurns,
        child: Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }
}
