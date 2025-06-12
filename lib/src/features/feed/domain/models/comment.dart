import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:soulee/src/features/feed/domain/models/reaction.dart';

class Comment {
  final String id;
  final String postId;
  final String? parentId; // for nested replies
  final String text;
  // final List<String> likes; // userIds who liked
  final DateTime createdAt;
  //counters
  final int? reactionCount;
  final int? commentCount;
  //commenter info
  final String userId;
  final String userName;
  final String? userProfileUrl;
  //frontend only
  Reaction? currentUserReaction;

  Comment({
    required this.id,
    required this.postId,
    required this.userId,
    required this.userName,
    this.userProfileUrl,
    required this.text,
    // this.likes = const [],
    this.parentId,
    required this.createdAt,
    this.currentUserReaction,
    this.reactionCount = 0,
    this.commentCount = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'postId': postId,
      'userId': userId,
      'userName': userName,
      'userProfileUrl': userProfileUrl,
      'text': text,
      // 'likes': likes,
      'parentId': parentId,
      'createdAt': Timestamp.fromDate(createdAt),
      'reactionCount': reactionCount,
      'commentCount': commentCount,
    };
  }

  factory Comment.fromMap(Map<String, dynamic> map) {
    return Comment(
      id: map['id'],
      postId: map['postId'],
      userId: map['userId'],
      userName: map['userName'],
      userProfileUrl: map['userProfileUrl'],
      text: map['text'],
      // likes: List<String>.from(map['likes'] ?? []),
      parentId: map['parentId'],
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      reactionCount: map['reactionCount'],
      commentCount: map['commentCount'],
    );
  }
}
