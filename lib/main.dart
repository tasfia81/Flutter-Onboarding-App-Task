import 'package:flutter/material.dart';
import 'package:flutter_onboarding_app_task/Utils/View/Screen/onboarding_screen_1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
     home: OnboardingScreen1(),
    );
  }
}
