import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/core/constants/api_colors.dart';
import 'package:hungry1/features/checkout/widgets/order_details.dart';
import 'package:hungry1/shared/custom_text.dart';

import '../../../shared/custom_buttom.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  String selectedMethod = "Cash";
  bool isCheck = false;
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
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
                text: "Order summary", size: 20, fontWeight: FontWeight.w600),
            Gap(10),
            OrderDetails(order: "23", taxes: "234", fees: "23", total: "23"),
            Gap(60),
            CustomText(
                text: "Payment methods", size: 20, fontWeight: FontWeight.w600),
            Gap(20),
            ListTile(
              onTap: () => setState(() => selectedMethod = 'Cash'),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              tileColor: Color(0xff3C2F2F),
              leading: Image.asset("assets/icons/cash.png", width: 50),
              title: CustomText(
                text: "Cash on Delivery",
                color: Colors.white,
              ),
              trailing: Radio<String>(
                activeColor: Colors.white,
                value: "Cash",
                groupValue: selectedMethod,
                onChanged: (value) => setState(() => selectedMethod = value!),
              ),
            ),
            Gap(10),
            ListTile(
              onTap: () => setState(() => selectedMethod = 'Visa'),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 16),
              tileColor: Colors.blue.shade900,
              leading: Image.asset("assets/icons/visa1.png", width: 50),
              title: CustomText(
                text: "Debit card",
                color: Colors.white,
              ),
              subtitle: CustomText(
                text: "3566 **** **** 0505",
                color: Colors.grey.shade400,
              ),
              trailing: Radio<String>(
                activeColor: Colors.white,
                value: "Visa",
                groupValue: selectedMethod,
                onChanged: (value) => setState(() => selectedMethod = value!),
              ),
            ),
            Gap(10),
            Row(
              children: [
                Checkbox(
                    activeColor: Colors.red,
                    value: isCheck,
                    onChanged: (v) {
                      setState(() {
                        isCheck = v!;
                      });
                    }),
                CustomText(
                  text: "Save card details for future payments",
                  color: Colors.grey.shade500,
                ),
              ],
            )
          ],
        ),
      ),
      bottomSheet: Container(
        height: 120,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade800,
                blurRadius: 14,
                offset: Offset(0, 0),
              )
            ]),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SingleChildScrollView(
                child: Column(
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
              ),
              Spacer(),
              CustomButtom(
                text: "Pay Now",
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => Dialog(
                        backgroundColor: Colors.transparent,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal:20,vertical: 200),
                          child: Container(
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(25),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.shade800,
                                    blurRadius: 14,
                                    offset: Offset(0, 0),
                                  )
                                ]),
                            child: Column(
                              children: [
                                CircleAvatar(
                                  radius: 40,
                                  backgroundColor: AppColors.primary,
                                  child: Icon(
                                    CupertinoIcons.check_mark,
                                    color: Colors.white,
                                    size: 30,
                                  ),
                                ),
                                Gap(20),
                                CustomText(text: "Success !",fontWeight: FontWeight.bold,size: 20,color: AppColors.primary,),
                                Gap(20),
                                CustomText(text: "Your payment was successful.\nA receipt for this purchase has \nbeen sent to your email.",color: Colors.grey.shade500,size: 15,),
                                Gap(30),
                                CustomButtom(text: "Close", onTap: (){
                                  Navigator.pop(context);
                                },
                                width: 150,
                                )
                              ],
                            ),
                          ),
                        )),
                  );
                },
                width: 130,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
