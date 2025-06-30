// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:soulee/src/features/feed/domain/models/posted_by.dart';
import 'package:soulee/src/features/feed/domain/models/reaction.dart';

enum PostPrivacy {
  global,
  knots,
  onlyMe;

  /// The string value that is sent to/from the API.
  String get apiValue {
    switch (this) {
      case PostPrivacy.global:
        return 'global';
      case PostPrivacy.knots:
        return 'knots';
      case PostPrivacy.onlyMe:
        return 'onlyMe';
    }
  }

  /// A user-friendly name for display in the UI.
  String get displayName {
    switch (this) {
      case PostPrivacy.global:
        return 'Global';
      case PostPrivacy.knots:
        return 'Knots';
      case PostPrivacy.onlyMe:
        return 'Only Me';
    }
  }

  IconData get icon {
    switch (this) {
      case PostPrivacy.global:
        return Icons.public;
      case PostPrivacy.knots:
        return Icons.group;
      case PostPrivacy.onlyMe:
        return Icons.lock;
    }
  }

  /// A safe way to create a [PostPrivacy] from a string from the API.
  /// Defaults to [PostPrivacy.global] if the input is null or unknown.
  static PostPrivacy fromString(String? value) {
    switch (value?.toLowerCase()) {
      case 'knots':
        return PostPrivacy.knots;
      case 'onlyme': // Handle potential variations from the API
      case 'only_me':
        return PostPrivacy.onlyMe;
      case 'global':
      default:
        return PostPrivacy.global;
    }
  }
}

// Import or define your new PostPrivacy enum here
// enum PostPrivacy { ... }

class Post extends Equatable {
  final bool? isVideo;
  final bool? isAudio;
  final PostPrivacy privacy;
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
    this.isAudio,
    this.refId,
    this.privacy = PostPrivacy.global,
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
      isAudio: json['isAudio'],
      refId: json['refId'],
      privacy: PostPrivacy.fromString(json['privacy']),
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
      'isAudio': isAudio,
      'refId': refId,
      'privacy': privacy.apiValue,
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
    bool? isAudio,
    PostPrivacy? privacy,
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
      isAudio: isAudio ?? this.isAudio,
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
    isAudio,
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
