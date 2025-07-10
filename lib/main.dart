import 'dart:developer';

import 'package:app_links/app_links.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:soulee/src/core/helpers/app_config.dart';
import 'package:soulee/src/core/presentation/app.dart';
import 'package:soulee/src/core/presentation/bootstrap.dart';
import 'package:soulee/src/features/feed/domain/models/hive_post.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

void main() async {
  AppConfig.initialize(environment: Environment.dev, baseUrl: 'https://dev.api.example.com', appName: 'Soulee (Dev)');
  WidgetsFlutterBinding.ensureInitialized();

  //preserve splash while checking logged in status on auth_status_cubit.dart
  FlutterNativeSplash.preserve(widgetsBinding: WidgetsFlutterBinding.ensureInitialized());

  await Hive.initFlutter();
  Hive.registerAdapter(HivePostAdapter());
  await bootStrap();

  setupCallkitListeners();

  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    handleIncomingCallRemoteMessage(message);
  });

  await localNotificationService.initialize();

  // Deep Link
  final appLinks = AppLinks();

  // Subscribe to all events (initial link and further)
  final sub = appLinks.uriLinkStream.listen((uri) {
    log("URI: ${uri.toString()}");
  });

  runApp(const App());
}
