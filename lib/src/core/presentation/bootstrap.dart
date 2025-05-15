import 'dart:developer';

import 'package:flutter/material.dart';

Future<void> bootStrap() async {
  log("Main running");
  WidgetsFlutterBinding.ensureInitialized();
}
