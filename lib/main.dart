import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_flutter/view/user_page/login_page.dart';
import 'core/app_route/app_route.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',

      // GetX transition setup
      defaultTransition: Transition.fadeIn,
      transitionDuration: Duration(milliseconds: 500),

      // Use only one (Not both!)
      initialRoute: AppRoute.loginpage,
      getPages: AppRoute.routes,
      home: LoginPage(),

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
    );
  }
}
