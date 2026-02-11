import 'package:flutter/material.dart';
import 'package:flutter_onboarding_app_task/Core/AppRoute.dart';
import 'package:flutter_onboarding_app_task/Utils/View/Screen/onboarding_screen_1.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      getPages: AppRoute.routes,
     home: OnboardingScreen1(),
    );
  }
}
