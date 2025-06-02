import 'package:flutter/material.dart';
import 'package:soulee/src/core/helpers/app_config.dart';
import 'package:soulee/src/core/presentation/app.dart';
import 'package:soulee/src/core/presentation/bootstrap.dart';

void main() async {

  AppConfig.initialize(environment: Environment.prod, baseUrl: 'https://dev.api.example.com', appName: 'Soulee');

  await bootStrap();
  runApp(const App());
  
}
