// hive_post.dart
import 'package:hive/hive.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/features/feed/domain/models/posted_by.dart';

part 'hive_post.g.dart';

@HiveType(typeId: 2)
class HivePost extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String? privacy;

  @HiveField(2)
  String postedAt;

  @HiveField(3)
  String? caption;

  @HiveField(4)
  List<String>? attachment;

  @HiveField(5)
  int? reactionCount;

  @HiveField(6)
  int? commentCount;

  @HiveField(7)
  List<String> tags;

  @HiveField(8)
  String postedById;

  @HiveField(9)
  String postedByName;

  @HiveField(10)
  String postedByImageUrl;

  @HiveField(11)
  HivePost? bindedPost;

  @HiveField(12)
  String? bindedPostId;

  @HiveField(13)
  int? bindedPostCount;

  HivePost({
    required this.id,
    this.privacy,
    required this.postedAt,
    this.caption,
    this.attachment,
    this.reactionCount,
    this.commentCount,
    required this.tags,
    required this.postedById,
    required this.postedByName,
    required this.postedByImageUrl,
    this.bindedPost,
    this.bindedPostId,
    this.bindedPostCount,
  });

  factory HivePost.fromPost(Post post) => HivePost(
    id: post.id,
    privacy: post.privacy.toString(),
    postedAt: post.postedAt,
    caption: post.caption,
    attachment: post.attachment,
    reactionCount: post.reactionCount,
    commentCount: post.commentCount,
    tags: post.tags,
    postedById: post.postedBy.id,
    postedByName: post.postedBy.name,
    postedByImageUrl: post.postedBy.imageUrl,
    bindedPostId: post.bindedPostId,
    bindedPostCount: post.bindedPostCount,
    bindedPost: post.bindedPost != null ? HivePost.fromPost(post.bindedPost!) : null,
  );

  Post toPost() => Post(
    id: id,
    privacy: PostPrivacy.fromString(privacy),
    postedAt: postedAt,
    caption: caption,
    attachment: attachment,
    reactionCount: reactionCount,
    commentCount: commentCount,
    tags: tags,
    postedBy: PostedBy(id: postedById, name: postedByName, imageUrl: postedByImageUrl),
    bindedPostId: bindedPostId,
    bindedPostCount: bindedPostCount,
    bindedPost: bindedPost?.toPost(),
  );
}
