import 'package:flutter/material.dart';
import 'package:hungry1/features/auth/views/login_view.dart';
import 'package:hungry1/features/auth/views/profile_view.dart';
import 'package:hungry1/features/auth/views/signup_view.dart';
import 'package:hungry1/features/card/views/card_view.dart';
import 'package:hungry1/root.dart';
import 'package:hungry1/splash.dart';

import 'features/checkout/views/checkout_view.dart';
import 'features/orderHistory/views/order_history_view.dart';
import 'features/product/views/product_details_views.dart';




void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      debugShowCheckedModeBanner: false,
      title: 'Hungry App',
      theme:ThemeData(
        scaffoldBackgroundColor: Colors.white,
      ) ,
      home: SplashView(),
    );
  }
}


