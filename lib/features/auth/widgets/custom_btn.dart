import 'package:flutter/material.dart';
import 'package:hungry1/core/constants/api_colors.dart';
import 'package:hungry1/shared/custom_text.dart';

class CustomAuthBtn extends StatelessWidget {
  const CustomAuthBtn({super.key, this.onTap, required this.text, this.color, this.textColor});
final Function()? onTap;
final String text;
  final Color ?color;
  final Color ?textColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:onTap,
      child: Container(
        height: 45,
        decoration: BoxDecoration(
          color: color??Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color:  Colors.white)
        ),
        width: double.infinity,
        child: Center(
          child: CustomText(
            text: text,
            fontWeight: FontWeight.bold,
            color: textColor ?? AppColors.primary,
            size: 16,
          ),
        ),
      ),
    );
  }
}
