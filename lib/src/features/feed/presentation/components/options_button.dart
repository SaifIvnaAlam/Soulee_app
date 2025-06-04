// import 'package:flutter/material.dart';
// import 'package:flutter_speed_dial/flutter_speed_dial.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:soulee/src/core/utility/app_colors.dart';

// class OpntionsButton extends StatefulWidget {
//   const OpntionsButton({super.key});

//   @override
//   State<OpntionsButton> createState() => _OpntionsButtonState();
// }

// class _OpntionsButtonState extends State<OpntionsButton> {
//   double _rotationTurns = 0.0;
//   @override
//   Widget build(BuildContext context) {
//     return Align(
//       alignment: Alignment.topRight,
//       child: Padding(
//         padding: EdgeInsets.only(top: 100),
//         child: SpeedDial(
//           direction: SpeedDialDirection.down,
//           backgroundColor: AppColors.primaryColor,
//           spacing: 8,
//           spaceBetweenChildren: 8,
//           buttonSize: const Size(44, 44),
//           childrenButtonSize: Size(40, 40),
//           children: [
//             SpeedDialChild(
//               onTap: () {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                     content: const Text('Memories feature is coming soon!'),
//                     behavior: SnackBarBehavior.floating,
//                     backgroundColor: Colors.black87,
//                     duration: const Duration(seconds: 2),
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                   ),
//                 );
//               },
//               shape: CircleBorder(),
//               child: SvgPicture.asset('assets/icons/memories.svg', height: 30),
//             ),
//             SpeedDialChild(
//               onTap: () {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                     content: const Text('Live Stream feature is coming soon!'),
//                     behavior: SnackBarBehavior.floating,
//                     backgroundColor: Colors.black87,
//                     duration: const Duration(seconds: 2),
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                   ),
//                 );
//               },
//               shape: CircleBorder(),
//               child: SvgPicture.asset('assets/icons/stream.svg', height: 30),
//             ),
//             SpeedDialChild(
//               onTap: () {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                     content: const Text('Voice feature is coming soon!'),
//                     behavior: SnackBarBehavior.floating,
//                     backgroundColor: Colors.black87,
//                     duration: const Duration(seconds: 2),
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                   ),
//                 );
//               },
//               shape: CircleBorder(),
//               child: SvgPicture.asset('assets/icons/voice.svg', height: 30),
//             ),
//           ],

//           onOpen: () {
//             setState(() {
//               _rotationTurns = 0.125;
//             });
//           },
//           onClose: () {
//             setState(() {
//               _rotationTurns = 0.0;
//             });
//           },
//           child: AnimatedRotation(
//             duration: Duration(seconds: 1),
//             turns: _rotationTurns,
//             child: Icon(Icons.add, color: Colors.white, size: 28),
//           ),
//         ),
//       ),
//     );
//   }
// }
