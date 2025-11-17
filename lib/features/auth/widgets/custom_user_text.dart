import 'package:flutter/material.dart';

class CustomUserText extends StatelessWidget {
  const CustomUserText({super.key,  required this.Text, required this.controller});
final TextEditingController controller;
final String Text;
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller ,
      cursorColor: Colors.white,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        fillColor: Colors.white,
        filled: true,
        labelText: Text,
        labelStyle: TextStyle(color: Colors.white),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(13),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(13),
        ),
      ),
    );
  }
}
