import 'package:flutter/material.dart';
import 'package:hungry1/shared/custom_text.dart';

import '../core/constants/api_colors.dart';

class CustomButtom extends StatelessWidget {
  const CustomButtom({super.key, required this.text, required this.onTap, this.width, this.color});
  final String text;
  final double ?width;
  final Function()? onTap;
  final Color ?color;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: 50,
        decoration: BoxDecoration(
          color: color ?? AppColors.primary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: CustomText(
            text: text,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
