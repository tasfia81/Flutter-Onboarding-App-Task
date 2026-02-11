import 'package:flutter/material.dart';

import '../../AppImages/app_images.dart';

class SearchButton extends StatelessWidget {
  const SearchButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Color(0xFF201A43),
        borderRadius: BorderRadius.circular(61),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset(AppImages.addLocation,height: 24,width: 24,),
            const SizedBox(width: 4,),
            Text(
              'Add your location',
              style: TextStyle(
                  fontWeight: FontWeight.w300,
                  fontSize: 16,
                  color: Colors.white30
              ),
            ),
          ],
        ),
      ),
    );
  }
}