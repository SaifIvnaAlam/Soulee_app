// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:soulee/src/features/feed/presentation/components/app_image_viewer.dart';

import '../../../auth/domain/models/user.dart';

class CoverAndProfileImage extends StatefulWidget {
  const CoverAndProfileImage({Key? key, required this.user}) : super(key: key);

  final Userx user;

  @override
  State<CoverAndProfileImage> createState() => _CoverAndProfileImageState();
}

class _CoverAndProfileImageState extends State<CoverAndProfileImage> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      clipBehavior: Clip.none,
      children: [
        AppImageViewer('imageUrl', height: 225, width: double.infinity),
        Positioned(
          bottom: -50,
          child: Hero(
            tag: widget.user.uuid,
            child: CircleAvatar(radius: 65, backgroundImage: CachedNetworkImageProvider(widget.user.imageUrl)),
          ),
        ),
      ],
    );
  }
}
