import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/core/constants/api_colors.dart';
import 'package:hungry1/features/product/widgets/spicy_slider.dart';
import 'package:hungry1/shared/custom_buttom.dart';
import 'package:hungry1/shared/custom_text.dart';

import '../widgets/topping_card.dart';

class ProductDetailsViews extends StatefulWidget {
  const ProductDetailsViews({super.key});

  @override
  State<ProductDetailsViews> createState() => _ProductDetailsViewsState();
}

class _ProductDetailsViewsState extends State<ProductDetailsViews> {
  double value = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Icon(Icons.arrow_back_ios_new)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SpicySlider(
                value: value,
                onChanged: (v) {
                  setState(() {
                    value = v;
                  });
                },
              ),
              Gap(40),
              CustomText(
                text: "Toppings",
                fontWeight: FontWeight.bold,
                size: 20,
              ),
              Gap(15),
              SingleChildScrollView(
                clipBehavior: Clip.none,
                scrollDirection: Axis.horizontal,
                child: Row(
                    children: List.generate(4, (index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ToppingCard(
                      text: "Tomato",
                      imgUrl: "assets/test/tomato.png",
                      onAdd: () {},
                    ),
                  );
                })),
              ),
              Gap(40),
              CustomText(
                text: "Side options",
                fontWeight: FontWeight.bold,
                size: 20,
              ),
              Gap(15),
              SingleChildScrollView(
                clipBehavior: Clip.none,
                scrollDirection: Axis.horizontal,
                child: Row(
                    children: List.generate(4, (index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ToppingCard(
                      text: "Tomato",
                      imgUrl: "assets/test/tomato.png",
                      onAdd: () {},
                    ),
                  );
                })),
              ),
              Gap(20),


              Gap(100),
            ],
          ),
        ),
      ),
      bottomSheet: Container(
        height: 120,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(topRight: Radius.circular(12),topLeft:Radius.circular(12), ),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade800,
                blurRadius: 14,
                offset: Offset(0, 0),
              )
            ]),
       child:  Padding(
         padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 20),
         child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: "Total",
                  fontWeight: FontWeight.w600,
                  size: 20,
                ),
                CustomText(
                  text: "\$ 15.11",
                  fontWeight: FontWeight.bold,
                  size: 20,
                ),
              ],
            ),
            Spacer(),
            CustomButtom(text: "Add To Cart", onTap: () {},width: 150,),

          ],
               ),
       ),
      ),
    );
  }
}
