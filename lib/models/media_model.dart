
enum MediaType {
  image,
  video,
  reel
}

class MediaModel {
  final String url;
  final MediaType mediaType;
  final String aspectRatio;
  final String? thumbnailUrl; // For video preview
  final Duration? duration; // For video/reel duration

  const MediaModel({
    required this.url,
    required this.mediaType,
    required this.aspectRatio,
    this.thumbnailUrl,
    this.duration,
  });

  // Helper method to determine aspect ratio value
  double get aspectRatioValue {
    switch (aspectRatio) {
      case '1:1':
        return 1.0;
      case '3:2':
        return 3.0 / 2.0;
      case '9:16':
        return 9.0 / 16.0;
      default:
        return 1.0; // Default to square if unknown
    }
  }
}