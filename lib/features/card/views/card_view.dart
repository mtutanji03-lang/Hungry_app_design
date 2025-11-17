import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/features/card/widgets/cart_item.dart';
import 'package:hungry1/features/checkout/views/checkout_view.dart';

import '../../../shared/custom_buttom.dart';
import '../../../shared/custom_text.dart';

class CardView extends StatefulWidget {
  const CardView({super.key});

  @override
  State<CardView> createState() => _CardViewState();
}

class _CardViewState extends State<CardView> {
  late List<int> quantities;
  int itemCount = 3;
  @override
  void initState() {
    quantities = List.generate(itemCount, (_) => 1);
    super.initState();
  }

  void onAdd(index) {
    setState(() {
      quantities[index]++;
    });
  }

  void onMin(index) {
    setState(() {
      if (quantities[index] > 1) quantities[index]--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: ListView.builder(
          padding: const EdgeInsets.only(
              bottom: 120, top: 80), // مساحة تحت للـ bottomSheet
          itemCount: itemCount,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 20, top: 8.0),
              child: CartItem(
                image: "assets/test/image6.png",
                text: "Hamburger",
                desc: "Veggie Burger",
                number: quantities[index],
                onAdd: () => onAdd(index),
                onMin: () => onMin(index),
              ),
            );
          },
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
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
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
              const Spacer(),
              CustomButtom(
                text: "Checkout",
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (ctx)=>CheckoutView()));
                },
                width: 150,
              ),
            ],
          ),
        ),

      ),
    );
  }
}
