import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:flutter_svg/svg.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/utility/app_colors.dart';

class OptionsFAB extends StatefulWidget {
  const OptionsFAB({super.key});

  @override
  State<OptionsFAB> createState() => _OptionsFABState();
}

class _OptionsFABState extends State<OptionsFAB> {
  double _rotationTurns = 0.0;
  @override
  Widget build(BuildContext context) {
    return SpeedDial(
      backgroundColor: AppColors.primaryColor,
      spacing: 8,
      spaceBetweenChildren: 8,
      children: [
        SpeedDialChild(
          shape: CircleBorder(),
          child: SvgPicture.asset('assets/icons/memories.svg', height: 30),
          label: 'Memories',
        ),
        SpeedDialChild(
          shape: CircleBorder(),
          child: SvgPicture.asset('assets/icons/stream.svg', height: 30),
          label: 'Live Stream',
        ),
        SpeedDialChild(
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
