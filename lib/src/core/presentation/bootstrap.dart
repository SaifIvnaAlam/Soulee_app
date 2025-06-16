// ignore_for_file: curly_braces_in_flow_control_structures

import 'dart:developer';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_callkit_incoming/entities/android_params.dart';
import 'package:flutter_callkit_incoming/entities/call_event.dart';
import 'package:flutter_callkit_incoming/entities/call_kit_params.dart';
import 'package:flutter_callkit_incoming/entities/ios_params.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:soulee/firebase_options.dart';
import 'package:soulee/src/core/helpers/hive_helper.dart';
import 'package:soulee/src/core/router/app_router_imports.dart';
import 'package:soulee/src/core/router/router_config.dart';
import 'package:soulee/src/core/utility/app_colors.dart';
import 'package:soulee/src/features/Chat/application/call_cubit.dart';
import 'package:soulee/src/sandbox/webroomrtc.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await handleIncomingCallRemoteMessage(message); // <--- HERE
}

Future<void> bootStrap() async {
  // log("Main running");
  WidgetsFlutterBinding.ensureInitialized();

  //app rotation, only portrait
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  //statusbar color
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(statusBarColor: AppColors.primaryColor));

  await Hive.initFlutter();
  final isFirstTime = await HiveHelper.isFirstTimeUser();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // await FirebaseAppCheck.instance.activate(
  //   androidProvider: AndroidProvider.playIntegrity,
  //   // webProvider: ReCaptchaV3Provider('your-recaptcha-site-key'),
  // );
  // await FlutterCallkitIncoming.requestFullIntentPermission();
  await requestNotificationPermission();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  setupCallkitListeners();
}

void navigateToCallScreen({
  required String callerName,
  required String callerImage,
  required String callId,
  required String callerId,
  required bool isCaller,
  required bool isVideoCall,
}) async {
  // var currentUser = await AuthRepository().getCurrentUserData();
  final currentUserId = await HiveHelper.getCurrentUserId();

  NavigationService.instance.navigatorKey.currentState?.push(
    MaterialPageRoute(
      builder: //
          (_) => CallScreen(
            name: callerName,
            imageUrl: callerImage,
            callId: callId,
            localId: currentUserId ?? '',
            remoteId: callerId,
            isCaller: isCaller,
            isVideoCall: isVideoCall,
          ),
    ),
  );
}

void setupCallkitListeners() {
  FlutterCallkitIncoming.onEvent.listen((event) async {
    print('🔔 Call kit Event: ${event?.event}');
    final callId = event?.body['id'];
    final extra = event?.body['extra'];

    switch (event!.event) {
      case Event.actionCallAccept:
        final callerId = extra['callerId'];
        final callerName = extra['callerName'] as String?;
        final callerImage = extra['callerImage'] as String?;
        final isVideoCall = extra['isVideoCall'] == true;
        navigateToCallScreen(
          callId: callId,
          callerId: callerId,
          isCaller: false,
          isVideoCall: isVideoCall,
          callerName: callerName ?? '',
          callerImage: callerImage ?? '',
        );
        await WebRTCRoomService().endCall(callId, CallStatus.answered.name);
        _handleCallStatusUI(CallStatus.answered.name);
        log('Call answered: $callId');
        break;

      case Event.actionCallDecline:
        await WebRTCRoomService().endCall(callId, CallStatus.declined.name);
        _handleCallStatusUI(CallStatus.declined.name);
        log('Call declined: $callId');
        break;

      case Event.actionCallEnded:
        await WebRTCRoomService().endCall(callId, CallStatus.ended.name);
        _handleCallStatusUI(CallStatus.ended.name);
        log('Call ended: $callId');
        break;

      default:
        log("Unhandled CallKit event: ${event.event}");
    }
  });
}

void _handleCallStatusUI(String callStatus) {
  if (callStatus == CallStatus.declined.name)
    CallCubit().callDeclined();
  else if (callStatus == CallStatus.ended.name)
    CallCubit().callEnded();
  else if (callStatus == CallStatus.missed.name)
    CallCubit().callMissed();
  else if (callStatus == CallStatus.idle.name)
    CallCubit().reset();
}

Future<void> handleIncomingCallRemoteMessage(RemoteMessage message) async {
  if (message.data['type'] == 'call') {
    final callId = message.data['callId'];
    final callerId = message.data['callerId'];
    final callerName = message.data['callerName'];
    final callerImage = message.data['callerImage'];
    final isCaller = message.data['isCaller'];
    final isVideoCall = message.data['isVideoCall'] == 'true';

    await FlutterCallkitIncoming.showCallkitIncoming(
      CallKitParams(
        id: callId,
        nameCaller: callerName,
        appName: 'Soulee',
        avatar: callerImage ?? 'assets/app_logo/appLogo.png',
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
