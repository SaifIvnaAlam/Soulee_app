import 'dart:convert';

class Post {
  final String id;
  final PostedBy postedBy;
  final String postedAt;
  final String? caption;
  final List<String>? images;
  final String? audio;
  final List<String>? flowers;
  final List<Comment>? comments;

  Post({
    required this.postedBy,
    required this.postedAt,
    required this.id,
    this.caption,
    this.images,
    this.flowers,
    this.comments,
    this.audio,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      postedBy: PostedBy.fromMap(json['postedBy']),
      postedAt: json['postedAt'],
      caption: json['caption'],
      images: List<String>.from(json['images'] ?? []),
      flowers: List<String>.from(json['flowers'] ?? []),
      audio: json['audio'],
      comments: (json['comments'] as List<dynamic>?)?.map((c) => Comment.fromMap(c)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'postedBy': postedBy.toMap(),
      'postedAt': postedAt,
      'caption': caption,
      'images': images,
      'flowers': flowers,
      'comments': comments?.map((c) => c.toMap()).toList(),
    };
  }
}

class PostedBy {
  final String id;
  final String name;
  final String imageUrl;

  PostedBy({required this.id, required this.name, required this.imageUrl});

  PostedBy copyWith({String? id, String? name, String? imageUrl}) {
    return PostedBy(id: id ?? this.id, name: name ?? this.name, imageUrl: imageUrl ?? this.imageUrl);
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'imageUrl': imageUrl};
  }

  factory PostedBy.fromMap(Map<String, dynamic> map) {
    return PostedBy(id: map['id'], name: map['name'], imageUrl: map['imageUrl']);
  }

  @override
  String toString() => 'PostedBy(id: $id, name: $name, imageUrl: $imageUrl)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PostedBy &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          imageUrl == other.imageUrl;

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ imageUrl.hashCode;
}

class Comment {
  final String commentedBy;
  final String comment;
  final String commentedAt;
  final String replies;
  final String flowers;

  Comment({
    required this.commentedBy,
    required this.comment,
    required this.commentedAt,
    required this.replies,
    required this.flowers,
  });

  Comment copyWith({String? commentedBy, String? comment, String? commentedAt, String? replies, String? flowers}) {
    return Comment(
      commentedBy: commentedBy ?? this.commentedBy,
      comment: comment ?? this.comment,
      commentedAt: commentedAt ?? this.commentedAt,
      replies: replies ?? this.replies,
      flowers: flowers ?? this.flowers,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'commentedBy': commentedBy,
      'comment': comment,
      'commentedAt': commentedAt,
      'replies': replies,
      'flowers': flowers,
    };
  }

  factory Comment.fromMap(Map<String, dynamic> map) {
    return Comment(
      commentedBy: map['commentedBy'],
      comment: map['comment'],
      commentedAt: map['commentedAt'],
      replies: map['replies'],
      flowers: map['flowers'],
    );
  }

  @override
  String toString() {
    return 'Comment(commentedBy: $commentedBy, comment: $comment, commentedAt: $commentedAt, replies: $replies, flowers: $flowers)';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Comment &&
          runtimeType == other.runtimeType &&
          commentedBy == other.commentedBy &&
          comment == other.comment &&
          commentedAt == other.commentedAt &&
          replies == other.replies &&
          flowers == other.flowers;

  @override
  int get hashCode =>
      commentedBy.hashCode ^ comment.hashCode ^ commentedAt.hashCode ^ replies.hashCode ^ flowers.hashCode;
}
