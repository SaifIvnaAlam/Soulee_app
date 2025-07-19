import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:permission_handler/permission_handler.dart';

class RequestPermissionHelper {
  Future<void> requestAllPermissions() async {
    await requestNotificationPermission();
    await requestMicrophonePermission();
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

  Future<void> requestMicrophonePermission() async {
    final status = await Permission.microphone.request();

    if (status.isGranted) {
      log('Microphone permission granted.');
    } else if (status.isDenied) {
      log('Microphone permission denied.');
    } else if (status.isPermanentlyDenied) {
      log('Microphone permission permanently denied. Please enable it from settings.');
    }
  }
}
