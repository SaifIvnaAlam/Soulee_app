import 'package:soulee/src/features/feed/domain/models/comment.dart';

class Post {
  final String? privacy;
  final String id;
  final PostedBy postedBy;
  final String postedAt;
  final String? caption;
  final List<String>? attachment; 
   final List<String>? flowers;
  final List<Comment>? comments;
  final List<String> tags;

  Post({
    this.privacy,
    required this.id,
    required this.postedBy,
    required this.postedAt,
    this.caption,
    this.attachment,
     this.flowers,
    this.comments,
    required this.tags,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      privacy: json['privacy'],
      id: json['id'],
      postedBy: PostedBy.fromMap(json['postedBy']),
      postedAt: json['postedAt'],
      caption: json['caption'],
      attachment: (json['attachment'] as List?)?.map((e) => e as String).toList(),
      flowers: (json['flowers'] as List?)?.map((e) => e as String).toList(),
      comments: (json['comments'] as List?)?.map((e) => Comment.fromMap(e)).toList(),
      tags: List<String>.from(json['tags'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'privacy': privacy,
      'id': id,
      'postedBy': postedBy.toMap(),
      'postedAt': postedAt,
      'caption': caption,
      'attachment': attachment,
      'flowers': flowers,
      'comments': comments?.map((e) => e.toMap()).toList(),
      'tags': tags,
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


class Flowers{
  
}