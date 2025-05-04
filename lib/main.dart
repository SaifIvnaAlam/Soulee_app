import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soulee/Forgot%20Password/confirm.dart';
import 'package:soulee/Forgot%20Password/enter_code.dart';
import 'package:soulee/Forgot%20Password/enter_email.dart';
import 'package:soulee/Forgot%20Password/reset_password.dart';
import 'package:soulee/Forgot%20Password/submit_code.dart';
import 'package:soulee/Forgot%20Password/successful.dart';
import 'package:soulee/Forgot%20Password/update_password.dart';
import 'package:soulee/Home%20Page/business_page.dart';
import 'package:soulee/Home%20Page/home_page.dart';
import 'package:soulee/Home%20Page/home_page2.dart';
import 'package:soulee/Home%20Page/main_wrapper_page.dart';
import 'package:soulee/Home%20Page/search_page.dart';
import 'package:soulee/Log%20in%20Page/get_started.dart';
import 'package:soulee/Log%20in%20Page/log_in.dart';
import 'package:soulee/Log%20in%20Page/sign_up.dart';
import 'package:soulee/Profile/menu_page.dart';
import 'package:soulee/Profile/profile_page.dart';
import 'package:soulee/Splalsh%20Page/splash_screen.dart';
import 'package:soulee/nav_page/view/nav_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: SearchPage()
    );
  }
}
