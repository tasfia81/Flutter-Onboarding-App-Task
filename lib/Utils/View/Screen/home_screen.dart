import 'package:flutter/material.dart';
import 'package:flutter_onboarding_app_task/Utils/View/CustomWidget/background_color.dart';
import 'package:flutter_onboarding_app_task/Utils/View/CustomWidget/custom_text.dart';
import 'package:flutter_onboarding_app_task/Utils/View/CustomWidget/search_button.dart';
import 'package:flutter_onboarding_app_task/Utils/View/CustomWidget/reminder_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List<bool> switchValues = [true, false, true];

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            CustomText(
              text: 'Selected Location',
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),

            const SizedBox(height: 12),

            SearchButton(),

            const SizedBox(height: 20),

            CustomText(
              text: 'Alarms',
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),

            const SizedBox(height: 15),

            ///============================ List.generate ================================
            ...List.generate(3, (index) {
              return ReminderTile(
                time: "7:10 pm",
                date: "Fri 21 Mar 2025",
                value: switchValues[index],
                onChanged: (val) {
                  setState(() {
                    switchValues[index] = val;
                  });
                },
              );
            }),

          ],
        ),
      ),
    );
  }
}

