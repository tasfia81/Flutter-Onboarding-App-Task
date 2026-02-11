import 'package:flutter/material.dart';
import 'package:flutter_onboarding_app_task/Core/AppRoute.dart';

import '../../AppImages/app_images.dart';
import 'package:get/get.dart';
class LocationButton extends StatelessWidget {
  const LocationButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Get.toNamed(AppRoute.homeScreen);
      },
      child: Container(
        height: 56,
        width: 327,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(57),
          border: Border.all(
              color: Colors.white,
              width: 1
          ),
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Use Current Location',
                style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 15,
                    color: Colors.white
                ),
              ),
              const SizedBox(width: 4,),
              Image.asset(AppImages.location,height: 24,width: 24,)

            ],
          ),
        ),
      ),
    );
  }
}