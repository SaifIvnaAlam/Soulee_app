import 'package:soulee/src/features/feed/domain/models/posted_by.dart';
import 'package:soulee/src/features/feed/domain/models/reaction.dart';

enum AudioType { song, voice, podcast }

class AudioModel {
  final String id;
  final String title;
  final String? description;
  final AudioType type;
  final String audioUrl;
  String coverImageUrl;
  PostedBy postedBy;
  final DateTime uploadedAt;
  final int playCount;
  final List<String> tags;
  Reaction? currentUserReaction;
  final int? reactionCount;
  final int? commentCount;

  AudioModel({
    required this.postedBy,
    required this.id,
    required this.title,
    this.description,
    required this.type,
    required this.audioUrl,
    required this.coverImageUrl,
    required this.uploadedAt,
    required this.playCount,
    required this.tags,
    this.reactionCount = 0,
    this.commentCount = 0,
    this.currentUserReaction,
  });

  Map<String, dynamic> toMap() {
    return {
      'reactionCount': reactionCount,
      'commentCount': commentCount,
      'id': id,
      'title': title,
      'description': description,
      'type': type,
      'audioUrl': audioUrl,
      'coverImageUrl': coverImageUrl,
      'postedBy': postedBy.toMap(),
      'uploadedAt': uploadedAt.toIso8601String(),
      'playCount': playCount,
      'tags': tags,
    };
  }

  factory AudioModel.fromMap(Map<String, dynamic> map) {
    return AudioModel(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      type: map['type'],
      audioUrl: map['audioUrl'],
      coverImageUrl: map['coverImageUrl'],
      postedBy: PostedBy.fromMap(map['postedBy']),
      uploadedAt: DateTime.parse(map['uploadedAt']),
      playCount: map['playCount'],
      tags: List<String>.from(map['tags']),
    );
  }
}
