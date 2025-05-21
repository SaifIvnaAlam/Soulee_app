import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:soulee/firebase_options.dart';
import 'package:soulee/src/core/helpers/hive_helper.dart';

Future<void> bootStrap() async {
  log("Main running");
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  final isFirstTime = await HiveHelper.isFirstTimeUser();


  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

}
