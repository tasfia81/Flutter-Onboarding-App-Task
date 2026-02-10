import 'package:flutter/material.dart';
import 'package:flutter_onboarding_app_task/Global/Controller/onboarding_controller.dart';
import 'package:flutter_onboarding_app_task/Utils/AppColors/app_colors.dart';
import 'package:flutter_onboarding_app_task/Utils/AppImages/app_images.dart';
import 'package:flutter_onboarding_app_task/Utils/View/CustomWidget/background_color.dart';
import 'package:flutter_onboarding_app_task/Utils/View/CustomWidget/custom_primary_button.dart';
import 'package:flutter_onboarding_app_task/Utils/View/CustomWidget/onboarding_image.dart';
import 'package:flutter_onboarding_app_task/Utils/View/Screen/location_screen.dart';
import 'package:get/get.dart';

class OnboardingScreen1 extends StatefulWidget {
  const OnboardingScreen1({super.key});

  @override
  State<OnboardingScreen1> createState() => _OnboardingScreen1State();
}

class _OnboardingScreen1State extends State<OnboardingScreen1> {
  final PageController _controller = PageController();
  final controller = Get.put(OnboardingController());
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF000435),
      body: GetBuilder<OnboardingController>(
          builder: (_) => Column(
            children: [
              ///============================= PageView ===================================
              Expanded(
               // flex: 3,
                child: PageView.builder(
                    controller: controller.pageController,
                    itemCount: controller.onboardingData.length,
                    onPageChanged: controller.onPageChanged,
                    itemBuilder: (context,index){
                      final item = controller.onboardingData[index];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        //mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Image.asset(item["image"]!, height: 429,width: double.infinity,fit: BoxFit.fill,),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Text(
                              item["title"]!,
                              style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFFFFFFFF)),
                              //textAlign: TextAlign.center,
                            ),
                          ),
                         // const SizedBox(height: 10),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Text(
                              item["desc"]!,
                              style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight:FontWeight.w400,
                                  color: AppColors.whiteColor,
                                // textAlign: TextAlign.center,
                            ),
                            ),
                          )
                        ],
                      );
                    }
                ),
              ),
              ///============================= Dots ===================================
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  controller.onboardingData.length,
                      (index) => Container(
                    margin: const EdgeInsets.all(4),
                    width: controller.currentPage == index ? 12 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: controller.currentPage == index
                          ? Color(0xff5200FF)
                          : Color(0xffBA99FF),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30,),
              GestureDetector(
                onTap: (){
                  Get.to(LocationScreen());
                },
                child: CustomPrimaryButton(
                    text: 'Next',
                    onTap: (){},
                    borderRadius: 69
                ),
              ),
            ],
          )
      )
    );
  }
}
