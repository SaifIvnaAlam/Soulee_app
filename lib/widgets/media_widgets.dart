import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../models/media_model.dart';

class MediaDisplayWidget extends StatelessWidget {
  final MediaModel media;

  const MediaDisplayWidget({super.key, required this.media});

  @override
  Widget build(BuildContext context) {
    switch (media.mediaType) {
      case MediaType.image:
        return ImageDisplayWidget(media: media);
      case MediaType.video:
      case MediaType.reel:
        return VideoDisplayWidget(media: media);
    }
  }
}

class ImageDisplayWidget extends StatelessWidget {
  final MediaModel media;

  const ImageDisplayWidget({super.key, required this.media});

  double _parseAspectRatio(String aspectRatio) {
    // Default to 1.0 (square) if parsing fails
    try {
      final parts = aspectRatio.split(':');
      final width = double.parse(parts[0]);
      final height = double.parse(parts[1]);
      return width / height;
    } catch (e) {
      return 1.0;
    }
  }

  @override
  Widget build(BuildContext context) {
    double aspectRatio = _parseAspectRatio(media.aspectRatio);

    return Container(
      color: Colors.black,
      child: AspectRatio(
        aspectRatio: aspectRatio,
        child: Image.network(
          media.url,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Center(
              child: CircularProgressIndicator(
                value: loadingProgress.expectedTotalBytes != null
                    ? loadingProgress.cumulativeBytesLoaded /
                    loadingProgress.expectedTotalBytes!
                    : null,
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey[200],
              child: const Icon(Icons.error_outline),
            );
          },
        )
      ),
    );
  }
}

class VideoDisplayWidget extends StatefulWidget {
  final MediaModel media;

  const VideoDisplayWidget({super.key, required this.media});

  @override
  State<VideoDisplayWidget> createState() => _VideoDisplayWidgetState();
}

class _VideoDisplayWidgetState extends State<VideoDisplayWidget> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    _controller = VideoPlayerController.network(widget.media.url);
    try {
      await _controller.initialize();
      setState(() {
        _isInitialized = true;
      });
    } catch (e) {
      debugPrint('Error initializing video: $e');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    if (!_isInitialized) {
      return SizedBox(
        width: screenWidth,
        height: screenWidth,
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    return SizedBox(
      width: screenWidth,
      height: screenWidth / _controller.value.aspectRatio,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AspectRatio(
            aspectRatio: _controller.value.aspectRatio,
            child: VideoPlayer(_controller),
          ),
          if (!_controller.value.isPlaying)
            IconButton(
              icon: const Icon(
                Icons.play_circle_outline,
                size: 50,
                color: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  _controller.play();
                });
              },
            ),
        ],
      ),
    );
  }
}
