import 'package:cloud_firestore/cloud_firestore.dart';

class Comment {
  final String id;
  final String postId;
  final String userId;
  final String userName;
  final String? userProfileUrl;
  final String text;
  final List<String> likes; // userIds who liked
  final String? parentId; // for nested replies
  final DateTime createdAt;

  Comment({
    required this.id,
    required this.postId,
    required this.userId,
    required this.userName,
    this.userProfileUrl,
    required this.text,
    this.likes = const [],
    this.parentId,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'postId': postId,
      'userId': userId,
      'userName': userName,
      'userProfileUrl': userProfileUrl,
      'text': text,
      'likes': likes,
      'parentId': parentId,
      'createdAt': Timestamp.fromDate(createdAt),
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
      likes: List<String>.from(map['likes'] ?? []),
      parentId: map['parentId'],
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }
}
