import 'package:soulee/src/features/feed/domain/models/post.dart';

abstract class IFeedRepository {
  Future<List<Post>> fetchPosts();
}
