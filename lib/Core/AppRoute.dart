import 'package:flutter_onboarding_app_task/Utils/View/Screen/home_screen.dart';
import 'package:flutter_onboarding_app_task/Utils/View/Screen/location_screen.dart';
import 'package:flutter_onboarding_app_task/Utils/View/Screen/onboarding_screen_1.dart';
import 'package:get/get.dart';
class AppRoute{
  ///================= Initial Routes ==================
  static const String onboardingScreen1 = '/onboarding_screen_1';
  static const String locationScreen = '/location_screen';
  static const String homeScreen = '/home_screen';


  static List<GetPage> routes = [

    ///===================== Authentication Routes =====================
    GetPage(name: locationScreen, page: () => const LocationScreen()),
    GetPage(name: homeScreen, page: () => const HomeScreen()),


  ];
}