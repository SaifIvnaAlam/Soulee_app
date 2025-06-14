import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import 'package:soulee/src/core/domain/app_notification.dart';
import 'package:soulee/src/core/helpers/firebase_helper.dart';

class NotificationServices {
  Future<bool> sendNotification({
    required String receiverUid,
    required String title,
    required String body,
    required NotificationType type,
  }) async {
    try {
      final docId = const Uuid().v4();
      final notification = await AppNotification.fromCurrentUser(id: docId, title: title, body: body, type: type);

      await FirebaseHelper.users.doc(receiverUid).collection('notifications').doc(docId).set(notification.toMap());
      log("Notification Sent");
      return true;
    } catch (e, st) {
      debugPrint('sendNotification error: $e\n$st');
      return false;
    }
  }
}
