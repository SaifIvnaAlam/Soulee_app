import 'package:share_plus/share_plus.dart';
import 'package:soulee/src/features/feed/domain/models/post.dart';
import 'package:timeago/timeago.dart' as timeago;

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
}
