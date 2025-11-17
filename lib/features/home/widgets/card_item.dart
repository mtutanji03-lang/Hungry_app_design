import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/core/constants/api_colors.dart';

import '../../../shared/custom_text.dart';

class CardItem extends StatelessWidget {
  const CardItem(
      {sup,
      required this.subtitle,
      required this.img,
      required this.title,
      required this.rate});
  final String subtitle;
  final String img;
  final String title;
  final String rate;
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              img,
              width: 150,
            ),
            Gap(10),
            CustomText(
              text: title,
              fontWeight: FontWeight.bold,
            ),
            CustomText(
              text: subtitle,
              fontWeight: FontWeight.w300,
            ),
            Row(
              children: [
                CustomText(text: "⭐ $rate"),
                Spacer(),
                Icon(Icons.favorite,color: AppColors.primary,)
              ],
            ),
          ],
        ),
      ),
    );
  }
}
