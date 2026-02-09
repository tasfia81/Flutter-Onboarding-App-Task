import 'package:flutter/material.dart';

class CustomPrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final double height;
  final double width;
  final double borderRadius;
  final Color backgroundColor;
  final Color textColor;
  final double fontSize;
  final FontWeight fontWeight;
  //final Color? borderColor;
  final double borderWidth;
  const CustomPrimaryButton({
    super.key, required this.text,
    required this.onTap,
    this.height = 56,
    this.width = double.maxFinite,
    required this.borderRadius,
    this.backgroundColor = const Color(0xFF5200FF),
    this.textColor = Colors.white,
    this.fontSize = 16,
    this.fontWeight = FontWeight.w700,
   // this.borderColor,
    this.borderWidth = 1,

  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
         onTap: onTap,
      child: Container(
        height: height,
        width: width,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: fontWeight,
            color: textColor
          ),
        ),
      ),
    );
  }
}
