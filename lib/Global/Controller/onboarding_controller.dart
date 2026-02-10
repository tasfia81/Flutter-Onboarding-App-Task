import 'package:flutter/material.dart';
import 'package:flutter_onboarding_app_task/Utils/AppImages/app_images.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  final PageController pageController = PageController();
  var currentPage = 0;

  final List<Map<String, String>> onboardingData = [
    {
      "image": AppImages.onboarding1,
      "title": "Discover the world, one\njourney at a time.",
      "desc": "From hidden gems to iconic destinations, we make\ntravel simple, inspiring, and unforgettable. Start\nyour next adventure today."
    },
    {
      "image": AppImages.onboarding2,
      "title": "Explore new horizons,\none step at a time.",
      "desc": "Every trip holds a story waiting to be lived. Let us\nguide you to experiences that inspire, connect, and\nlast a lifetime."
    },
    {
      "image": AppImages.onboarding3,
      "title": "See the beauty, one\njourney at a time.",
      "desc": "Travel made simple and exciting—discover places\nyou’ll love and moments you’ll never forget."
    },
  ];

  void onPageChanged(int index) {
    currentPage = index;
    update(); // UI update
  }

  void nextPage() {
    if (currentPage < onboardingData.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      Get.offAllNamed('/home_screen');
    }
  }
 }

