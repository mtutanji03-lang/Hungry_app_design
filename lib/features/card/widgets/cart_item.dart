import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../core/constants/api_colors.dart';
import '../../../shared/custom_buttom.dart';
import '../../../shared/custom_text.dart';

class CartItem extends StatelessWidget {
  const CartItem(
      {super.key,
      required this.image,
      required this.text,
      required this.desc,
      this.onAdd,
      this.onMin,
      this.onRemove,
      required this.number});
  final String image, text, desc;
  final Function()? onAdd;
  final Function()? onMin;
  final Function()? onRemove;
  final int number;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(image, width: 150),
                CustomText(
                  text: text,
                  fontWeight: FontWeight.bold,
                  size: 20,
                ),
                CustomText(text: desc)
              ],
            ),
            Spacer(),
            Column(
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: onAdd,
                      child: CircleAvatar(
                        child: Icon(
                          CupertinoIcons.add,
                          color: Colors.white,
                        ),
                        backgroundColor: AppColors.primary,
                      ),
                    ),
                    Gap(20),
                    CustomText(
                      text: number.toString(),
                      fontWeight: FontWeight.bold,
                      size: 25,
                    ),
                    Gap(20),
                    GestureDetector(
                      onTap: onMin,
                      child: CircleAvatar(
                        child: Icon(
                          CupertinoIcons.minus,
                          color: Colors.white,
                        ),
                        backgroundColor: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                Gap(30),
                CustomButtom(
                  text: "Remove",
                  onTap: onRemove,
                    width: 150
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
