import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:soulee/src/core/helpers/app_config.dart';
import 'package:soulee/src/core/presentation/app.dart';
import 'package:soulee/src/core/presentation/bootstrap.dart';
import 'package:soulee/src/features/feed/domain/models/hive_post.dart';

void main() async {
  AppConfig.initialize(
    environment: Environment.dev,
    baseUrl: 'https://dev.api.example.com',
    appName: 'Soulee (Dev)',
  );
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(HivePostAdapter());
  await bootStrap();
  runApp(const App());
}
