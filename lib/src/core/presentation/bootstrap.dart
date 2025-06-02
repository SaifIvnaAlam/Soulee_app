import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_callkit_incoming/entities/android_params.dart';
import 'package:flutter_callkit_incoming/entities/call_kit_params.dart';
import 'package:flutter_callkit_incoming/entities/ios_params.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:soulee/firebase_options.dart';
import 'package:soulee/src/core/helpers/hive_helper.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await handleIncomingCallRemoteMessage(message); // <--- HERE
}
Future<void> bootStrap() async {
  log("Main running");
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  final isFirstTime = await HiveHelper.isFirstTimeUser();


  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // await FlutterCallkitIncoming.requestFullIntentPermission();
  await requestNotificationPermission();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
}

Future<void> handleIncomingCallRemoteMessage(RemoteMessage message) async {
  if (message.data['type'] == 'call') {
    final callId = message.data['callId'];
    final callerId = message.data['callerId'];
    final callerName = message.data['callerName'];
    final isCaller = message.data['isCaller'];
    final isVideoCall = message.data['isVideoCall'] == 'true';

    await FlutterCallkitIncoming.showCallkitIncoming(
      CallKitParams(
        id: callId,
        nameCaller: callerName,
        appName: 'Soulee',
        avatar: 'https://example.com/avatar.png',
        handle: 'Caller',
        type: 0,
        duration: 30000,
        textAccept: 'Accept',
        textDecline: 'Decline',

        extra: {'callerId': callerId, 'isVideoCall': isVideoCall, 'isCaller': isCaller},
        android: const AndroidParams(
          isCustomNotification: true,
          isShowLogo: false,
          ringtonePath: 'system_ringtone_default',
          backgroundColor: '#2D2D2D',
          backgroundUrl: '',
          actionColor: '#4CAF50',
        ),
        ios: const IOSParams(iconName: 'CallKitIcon', handleType: 'generic'),
      ),
    );
  }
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
