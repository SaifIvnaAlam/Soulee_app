import 'dart:developer';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/core/utility/assets.dart';

class ProfilePicBlob extends StatelessWidget {
  ProfilePicBlob({super.key, required this.profilePicUrl, this.profilePicFile, this.size = 60});

  final String? profilePicUrl;
  final File? profilePicFile;

  final double size;
  static const _placeholderPath = Assets.malePng;

  // Decode the images
  Future<ui.Image> _decodeImage(Uint8List bytes) async {
    final codec = await ui.instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    return frame.image;
  }

  // Asset image loader (for placeholder)
  Future<ui.Image> _loadUiImageFromAsset(String path) async {
    final byteData = await rootBundle.load(path);
    return _decodeImage(byteData.buffer.asUint8List());
  }

  // Network image loader
  Future<ui.Image> _loadUiImageFromNetwork(String url) async {
    // Using DefaultCacheManager for caching. Because Cached Network Image doesn't work here.
    final file = await DefaultCacheManager().getSingleFile(url);
    final bytes = await file.readAsBytes();
    return _decodeImage(bytes);
  }

  // Load the profile picture
  Future<ui.Image> _loadProfileImage() async {
    if (profilePicFile != null) {
      try {
        final bytes = await profilePicFile!.readAsBytes();
        return await _decodeImage(bytes);
      } catch (e) {
        log("Failed to load local file: $e");
      }
    }

    if (profilePicUrl == null || profilePicUrl!.trim().isEmpty) {
      return await _loadUiImageFromAsset(_placeholderPath);
    }

    final trimmed = profilePicUrl!.trim();

    if (trimmed.startsWith('assets/')) {
      return await _loadUiImageFromAsset(trimmed);
    }

    final uri = Uri.tryParse(trimmed);
    if (uri != null && uri.hasScheme && uri.host.isNotEmpty) {
      try {
        return await _loadUiImageFromNetwork(trimmed);
      } catch (e) {
        log("Failed to load network image: $e. Falling back to placeholder.");
      }
    }

    return await _loadUiImageFromAsset(_placeholderPath);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ui.Image>>(
      future: Future.wait([_loadProfileImage(), _loadUiImageFromAsset(Assets.ProfilePicBlobPng)]),
      builder: (context, snapshot) {
        // Image Loading Indicator
        if (snapshot.connectionState == ConnectionState.waiting || !snapshot.hasData) {
          return SizedBox(
            width: size,
            height: size,
            child: Center(
              child: SizedBox(
                width: size * 0.4,
                height: size * 0.4,
                child: const CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          );
        }

        if (snapshot.hasError) {
          // Show error in image box, if failed to load
          return SizedBox(width: size, height: size, child: Icon(Icons.error_outline, color: AppColors.primaryColor));
        }

        final profileImage = snapshot.data![0];
        final maskImage = snapshot.data![1];

        return SizedBox(
          width: size,
          height: size,
          // Mask the image
          child: ShaderMask(
            blendMode: BlendMode.dstIn,
            shaderCallback: (bounds) {
              return ImageShader(
                maskImage,
                TileMode.clamp,
                TileMode.clamp,
                Matrix4.identity().scaled(bounds.width / maskImage.width, bounds.height / maskImage.height).storage,
              );
            },
            // Image that will be masked.
            child: CustomPaint(
              size: Size(size, size),
              painter: _ImageFitPainter(image: profileImage, fit: BoxFit.cover),
            ),
          ),
        );
      },
    );
  }
}

// Helper class for masking the image
class _ImageFitPainter extends CustomPainter {
  final ui.Image image;
  final BoxFit fit;

  _ImageFitPainter({required this.image, this.fit = BoxFit.cover});

  @override
  void paint(Canvas canvas, Size size) {
    // 1. Fill the entire canvas with gray before drawing the image
    final bgPaint = Paint()..color = AppColors.grayLight;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);

    // 2. Draw the image over the gray background
    paintImage(canvas: canvas, rect: Rect.fromLTWH(0, 0, size.width, size.height), image: image, fit: fit);
  }

  @override
  bool shouldRepaint(covariant _ImageFitPainter oldDelegate) {
    return oldDelegate.image != image || oldDelegate.fit != fit;
  }
}
