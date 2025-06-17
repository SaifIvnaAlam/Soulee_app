import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:soulee/src/core/domain/app_notification.dart';
import 'package:soulee/src/core/helpers/firebase_helper.dart';

class NotificationRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // real-time stream of notifications.
  Stream<List<AppNotification>> getNotificationsStream() {
    final user = _auth.currentUser;
    if (user == null) return Stream.value([]);

    return FirebaseHelper.users
        .doc(user.uid)
        .collection('notifications')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) => AppNotification.fromMap(doc.data())).toList();
        });
  }

  Future<void> deleteNotification(String notificationId) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception("Cannot delete notification: No user is signed in.");
    }
    try {
      await FirebaseHelper.users.doc(user.uid).collection('notifications').doc(notificationId).delete();
      log('Deleted notification: $notificationId');
    } catch (e) {
      log('Error deleting notification: $e');
      rethrow;
    }
  }
}
