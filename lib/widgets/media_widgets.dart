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

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.network(
          media.url,
          fit: BoxFit.contain,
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
        ),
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
    if (!_isInitialized) {
      return AspectRatio(
        aspectRatio: widget.media.aspectRatioValue,
        child: Container(
          color: Colors.black,
          child: const Center(
            child: CircularProgressIndicator(),
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
      ),
      child: AspectRatio(
        aspectRatio: widget.media.aspectRatioValue,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Center(
              child: AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              ),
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
      ),
    );
  }
}