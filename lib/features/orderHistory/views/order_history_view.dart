import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/core/constants/api_colors.dart';
import 'package:hungry1/shared/custom_buttom.dart';

import '../../../shared/custom_text.dart';

class OrderHistoryView extends StatelessWidget {
  const OrderHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: ListView.builder(
          padding: const EdgeInsets.only(
              bottom: 120, top: 80), // مساحة تحت للـ bottomSheet
          itemCount: 3,
          itemBuilder: (context, index) {
            return Card(
              color: Colors.white,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset("assets/test/image6.png", width: 150),
                          ],
                        ),
                        Spacer(),
                        Column(
                          children: [
                            CustomText(
                              text: "Hamburger",
                              fontWeight: FontWeight.bold,
                              size: 20,
                            ),
                            CustomText(text: "Veggie Burger"),
                            CustomText(text: "Qty: x3"),
                            CustomText(text: "Price : \$20"),
                          ],
                        ),
                      ],
                    ),
                    Gap(20),
                    CustomButtom(
                      text: "Re Order",
                      onTap: () {},
                      width: double.infinity,
                      color: AppColors.primary.withOpacity(0.9),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
