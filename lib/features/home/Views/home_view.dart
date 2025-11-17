import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/core/constants/api_colors.dart';
import 'package:hungry1/features/home/widgets/card_item.dart';
import 'package:hungry1/features/product/views/product_details_views.dart';
import 'package:hungry1/shared/custom_text.dart';

import '../../../core/constants/api_colors.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List category = [
    'All',
    'Combo',
    'Sliders',
    'Classic',
  ];
  int selectedCategory = 0;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus,
        child: Scaffold(
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Gap(60),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Gap(20),
                          SvgPicture.asset(
                            "assets/logo/logo.svg",
                            color: AppColors.primary,
                            height: 40,
                          ),
                          Gap(7),
                          CustomText(
                            text: "Mohammad, Tutanjiko",
                            size: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade600,
                          ),
                        ],
                      ),
                      Spacer(),
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: AppColors.primary,
                        child: Icon(
                          Icons.person,
                          color: Colors.white,
                        ),
                      )
                    ],
                  ),
                  Gap(20),
                  Material(
                    elevation: 3,
                    shadowColor: Colors.grey,
                    borderRadius: BorderRadius.circular(15),
                    child: TextField(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(CupertinoIcons.search),
                        hintText: "Search...",
                        fillColor: Colors.white,
                        filled: true,
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(color: Colors.white)),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(color: Colors.white)),
                      ),
                    ),
                  ),
                  Gap(20),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                        children: List.generate(
                      category.length,
                      (index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedCategory = index;
                            });
                          },
                          child: Container(
                              margin: EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                color: selectedCategory == index
                                    ? AppColors.primary
                                    : Color(0xffF3F4F6),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              padding: EdgeInsets.symmetric(
                                vertical: 5,
                                horizontal: 30,
                              ),
                              child: CustomText(
                                text: category[index],
                                fontWeight: FontWeight.w500,
                                color: selectedCategory == index
                                    ? Colors.white
                                    : Colors.grey.shade700,
                              )),
                        );
                      },
                    )),
                  ),
                  Gap(25),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (ctx) => ProductDetailsViews()));
                    },
                    child: GridView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: 6,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.9,
                        mainAxisSpacing: 4,
                      ),
                      itemBuilder: (context, index) {
                        return CardItem(
                          subtitle: "Wendy's Burger",
                          img: "assets/test/image6.png",
                          title: "Cheeseburger",
                          rate: "4.9",
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
