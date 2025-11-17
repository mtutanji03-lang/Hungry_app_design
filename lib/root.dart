import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hungry1/core/constants/api_colors.dart';
import 'package:hungry1/features/auth/views/profile_view.dart';
import 'package:hungry1/features/card/views/card_view.dart';
import 'package:hungry1/features/home/Views/home_view.dart';
import 'package:hungry1/features/orderHistory/views/order_history_view.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  late PageController controller;
  late List<Widget> screens;
  int currentScreen = 0;
  @override
  void initState() {
    screens = [
      const HomeView(),
      const CardView(),
      const OrderHistoryView(),
      const ProfileView(),
    ];
    controller = PageController(initialPage: currentScreen);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: controller,
        children: screens,
        physics: NeverScrollableScrollPhysics(),//don't Scroll the Interface physics just on tap
      ),
      bottomNavigationBar: Container(
        padding:const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(7),
        ),
        child: BottomNavigationBar(
          currentIndex: currentScreen,
          elevation: 0,
          backgroundColor: Colors.transparent,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey.shade500.withOpacity(0.7),
          items: [
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.cart),
              label: "Cart",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.local_restaurant_sharp),
              label: "Order History",
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.profile_circled),
              label: "Profile",
            ),
          ],
          onTap: (index) {
            setState(() {
              currentScreen=index;
            });
            controller.jumpToPage(currentScreen);
          },
        ),
      ),
    );
  }
}
