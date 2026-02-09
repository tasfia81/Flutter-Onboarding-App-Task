import 'package:flutter/material.dart';
import 'package:flutter_onboarding_app_task/Utils/AppImages/app_images.dart';

class OnboardingScreen1 extends StatefulWidget {
  const OnboardingScreen1({super.key});

  @override
  State<OnboardingScreen1> createState() => _OnboardingScreen1State();
}

class _OnboardingScreen1State extends State<OnboardingScreen1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade900,
      body: Column(
        children: [
          Image.asset(
              AppImages.onboarding1,
            height: 429,
            width: double.infinity,
          )
        ],
      ),
    );
  }
}
