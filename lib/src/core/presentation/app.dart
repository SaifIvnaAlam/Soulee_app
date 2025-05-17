import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:soulee/src/features/HomePage/home_page.dart';
import 'package:soulee/src/features/NavPage/view/nav_view.dart';
import 'package:soulee/src/features/auth/application/sign_up_cubit/sign_up_cubit.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';
import 'package:soulee/src/features/auth/presentation/sign_up_page.dart';
import 'package:soulee/src/sandbox/presentation/sandbox_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignUpCubit(AuthRepository()),
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Soulee',
        theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
        home: NavPageView(),
      ),
    );
  }
}
