import 'package:flutter/material.dart';
import 'package:flutter_onboarding_app_task/Core/AppRoute.dart';
import 'package:flutter_onboarding_app_task/Utils/AppImages/app_images.dart';
import 'package:flutter_onboarding_app_task/Utils/View/CustomWidget/custom_primary_button.dart';
import 'package:flutter_onboarding_app_task/Utils/View/CustomWidget/custom_text.dart';
import 'package:get/get.dart';

import '../CustomWidget/location_button.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
         backgroundColor: Color(0xFF000435),
         body: SingleChildScrollView(
           child: Padding(
             padding: const EdgeInsets.all(20),
             child: Center(
               child: Column(
                 children: [
                   CustomText(
                       text: 'Welcome! Your Smart\n        Travel Alarm',
                       fontSize:40, fontWeight: FontWeight.w600,
                       color: Colors.white
                   ),
                   const SizedBox(height: 15,),
                   CustomText(
                       text: 'Stay on schedule and enjoy every\n        moment of your journey.',
                       fontSize: 20,
                       fontWeight: FontWeight.w400,
                       color: Colors.white
                   ),
                   const SizedBox(height: 70,),
                   Image.asset(AppImages.car,height: 215,width: 305,),
                   const SizedBox(height: 70,),
                   LocationButton(),
                   const SizedBox(height: 15,),
                   CustomPrimaryButton(
                     height: 56,
                       width: 327,
                       text: 'Home',
                     fontWeight: FontWeight.w400,
                     onTap: (){
                         Get.toNamed(AppRoute.homeScreen);
                   },
                       borderRadius: 57,
                   )
                 ],
               ),
             ),
           ),
         ),
    );
  }
}


