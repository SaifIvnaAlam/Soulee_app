import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';

enum NotificationType {
  like,
  comment,
  follow,
  mention,
  message,
  knotRequest,
}

extension NotificationTypeExtension on NotificationType {
  String get name => toString().split('.').last;

  static NotificationType fromString(String value) {
    return NotificationType.values.firstWhere(
      (e) => e.name == value,
      orElse: () => NotificationType.message,
    );
  }
}

class AppNotification {
  final String id;
  final String title;
  final String body;
  final NotificationType type;
  final String senderUid;
  final DateTime createdAt;
  final bool read;

  const AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.senderUid,
    required this.createdAt,
    this.read = false,
  });

  /// Async factory that auto-fills senderUid from current user
  static Future<AppNotification> fromCurrentUser({
    required String id,
    required String title,
    required String body,
    required NotificationType type,
    DateTime? createdAt,
    bool read = false,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw Exception("No current user signed in");
    }

    return AppNotification(
      id: id,
      title: title,
      body: body,
      type: type,
      senderUid: user.uid,
      createdAt: createdAt ?? DateTime.now(),
      read: read,
    );
  }

  AppNotification copyWith({
    String? id,
    String? title,
    String? body,
    NotificationType? type,
    String? senderUid,
    DateTime? createdAt,
    bool? read,
  }) {
    return AppNotification(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      type: type ?? this.type,
      senderUid: senderUid ?? this.senderUid,
      createdAt: createdAt ?? this.createdAt,
      read: read ?? this.read,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'type': type.name,
      'senderUid': senderUid,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'read': read,
    };
  }

  factory AppNotification.fromMap(Map<String, dynamic> map) {
    return AppNotification(
      id: map['id'] as String,
      title: map['title'] as String,
      body: map['body'] as String,
      type: NotificationTypeExtension.fromString(map['type'] as String),
      senderUid: map['senderUid'] as String,
      createdAt:
          DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
      read: map['read'] as bool? ?? false,
    );
  }

  String toJson() => json.encode(toMap());

  factory AppNotification.fromJson(String source) =>
      AppNotification.fromMap(json.decode(source));

  @override
  String toString() {
    return 'AppNotification(id: $id, title: $title, body: $body, type: $type, senderUid: $senderUid, createdAt: $createdAt, read: $read)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is AppNotification &&
        other.id == id &&
        other.title == title &&
        other.body == body &&
        other.type == type &&
        other.senderUid == senderUid &&
        other.createdAt == createdAt &&
        other.read == read;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        title.hashCode ^
        body.hashCode ^
        type.hashCode ^
        senderUid.hashCode ^
        createdAt.hashCode ^
        read.hashCode;
  }
}
