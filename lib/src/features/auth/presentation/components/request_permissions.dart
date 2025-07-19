import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:permission_handler/permission_handler.dart';

class RequestPermissions {
  Future<void> requestAllPermissions() async {
    requestNotificationPermission();
  }

  Future<void> requestNotificationPermission() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: true,
      provisional: false,
      sound: true,
    );

    log('User granted permission: ${settings.authorizationStatus}');

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      log('Push Notification permission granted.');
    } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
      log('Provisional permission granted.');
    } else {
      log('Push Notification permission denied.');
    }

    if (await Permission.notification.isDenied) {
      await Permission.notification.request();
    }
  }
}
