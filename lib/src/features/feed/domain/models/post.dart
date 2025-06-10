// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:soulee/src/features/feed/domain/models/reaction.dart';

class Post extends Equatable {
  final bool? isVideo;
  final String? privacy;
  final String id;
  final PostedBy postedBy;
  final String postedAt;
  final String? caption;
  final List<String>? attachment;
  final int? reactionCount;
  final int? commentCount;
  final List<String> tags;
  final String? refId;
  Reaction? currentUserReaction;

  Post({
    this.isVideo,
    this.refId,
    this.privacy,
    required this.id,
    required this.postedBy,
    required this.postedAt,
    this.caption,
    this.attachment,
    this.reactionCount = 0,
    this.commentCount = 0,
    required this.tags,
    this.currentUserReaction,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      isVideo: json['isVideo'],
      refId: json['refId'],
      privacy: json['privacy'],
      id: json['id'],
      postedBy: PostedBy.fromMap(json['postedBy']),
      postedAt: json['postedAt'],
      caption: json['caption'],
      attachment: (json['attachment'] as List?)?.map((e) => e as String).toList(),
      reactionCount: json['reactionCount'],
      commentCount: json['commentCount'],
      tags: List<String>.from(json['tags'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isVideo': isVideo,
      'refId': refId,
      'privacy': privacy,
      'id': id,
      'postedBy': postedBy.toMap(),
      'postedAt': postedAt,
      'caption': caption,
      'attachment': attachment,
      'reactionCount': reactionCount,
      'commentCount': commentCount,
      'tags': tags,
    };
  }

  Post copyWith({
    bool? isVideo,
    String? privacy,
    String? id,
    PostedBy? postedBy,
    String? postedAt,
    String? caption,
    List<String>? attachment,
    int? reactionCount,
    int? commentCount,
    List<String>? tags,
    String? refId,
    Reaction? currentUserReaction,
  }) {
    return Post(
      isVideo: isVideo ?? this.isVideo,
      privacy: privacy ?? this.privacy,
      id: id ?? this.id,
      postedBy: postedBy ?? this.postedBy,
      postedAt: postedAt ?? this.postedAt,
      caption: caption ?? this.caption,
      attachment: attachment ?? this.attachment,
      reactionCount: reactionCount ?? this.reactionCount,
      commentCount: commentCount ?? this.commentCount,
      tags: tags ?? this.tags,
      refId: refId ?? this.refId,
      currentUserReaction: currentUserReaction,
    );
  }

  @override
  List<Object?> get props => [
    isVideo,
    privacy,
    id,
    postedBy,
    postedAt,
    caption,
    attachment,
    reactionCount,
    commentCount,
    tags,
    refId,
    currentUserReaction,
  ];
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

// class Attachment {
//   String attachmentPath;
//   String attachmentType;
//   Attachment({required this.attachmentPath, required this.attachmentType});

//   Attachment copyWith({String? attachmentPath, String? attachmentType}) {
//     return Attachment(
//       attachmentPath: attachmentPath ?? this.attachmentPath,
//       attachmentType: attachmentType ?? this.attachmentType,
//     );
//   }

//   Map<String, dynamic> toMap() {
//     return <String, dynamic>{'attachmentPath': attachmentPath, 'attachmentType': attachmentType};
//   }

//   factory Attachment.fromMap(Map<String, dynamic> map) {
//     return Attachment(attachmentPath: map['attachmentPath'] as String, attachmentType: map['attachmentType'] as String);
//   }

//   String toJson() => json.encode(toMap());

//   factory Attachment.fromJson(String source) => Attachment.fromMap(json.decode(source) as Map<String, dynamic>);

//   @override
//   String toString() => 'Attachment(attachmentPath: $attachmentPath, attachmentType: $attachmentType)';

//   @override
//   bool operator ==(covariant Attachment other) {
//     if (identical(this, other)) return true;

//     return other.attachmentPath == attachmentPath && other.attachmentType == attachmentType;
//   }

//   @override
//   int get hashCode => attachmentPath.hashCode ^ attachmentType.hashCode;
// }
