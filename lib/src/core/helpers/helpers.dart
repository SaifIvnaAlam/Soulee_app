import 'dart:developer';
import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:video_thumbnail/video_thumbnail.dart';

class Helpers {
  static String getTimeAgo(String postedAt, {bool isShort = false}) {
    try {
      final postTime = DateTime.parse(postedAt);
      return timeago.format(postTime, allowFromNow: false, locale: isShort ? 'en_short' : 'en');
    } catch (e) {
      return 'just now';
    }
  }

  static Future<void> sharePost(Post post) async {
    final content = '${post.caption}\n';
    if (post.attachment?.isNotEmpty == true) {
      Share.share('$content\n${post.attachment![0]}');
    } else {
      Share.share(content);
    }
  }
  static Future<String?> generateThumbnail(String videoUrl, String postId) async {
    final tempDir = await getTemporaryDirectory();
    final postFolder = Directory('${tempDir.path}/posts/videos/$postId');

    if (!postFolder.existsSync()) {
      postFolder.createSync(recursive: true);
    }

    final customThumbnailPath = '${postFolder.path}/${DateTime.now().millisecondsSinceEpoch}.jpg';

    final thumbnailPath = await VideoThumbnail.thumbnailFile(
      video: videoUrl,
      thumbnailPath: customThumbnailPath,
      imageFormat: ImageFormat.JPEG,
      maxHeight: 250,
      quality: 100,
    );

    log('Generated thumbnail at: $thumbnailPath');
    return thumbnailPath;
  }
  
}
