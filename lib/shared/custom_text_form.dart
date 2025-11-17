import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hungry1/core/constants/api_colors.dart';

class CustomTextForm extends StatefulWidget {
  const CustomTextForm(
      {super.key,
      required this.text,
      required this.isPassword,
      required this.controller});
  final String text;
  final bool isPassword;
  final TextEditingController controller;

  @override
  State<CustomTextForm> createState() => _CustomTextFormState();
}

class _CustomTextFormState extends State<CustomTextForm> {
  late bool _obscureText;
  @override
  void initState() {
    _obscureText = widget.isPassword;
    super.initState();
  }

  void _togglePassword() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value == null||value.isEmpty) {
          return " pless fill${widget.text}";
        }
        null;
      },
      style: TextStyle(
        color: Colors.white
      ),
      obscureText: _obscureText,
      cursorHeight: 20,
      controller: widget.controller,
      cursorColor: AppColors.primary,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        hintText: widget.text,
        hintStyle: TextStyle(
          color: Colors.white
        ),
        suffixIcon: widget.isPassword
            ? GestureDetector(
                onTap: _togglePassword,
                child: _obscureText
                    ? Icon(CupertinoIcons.eye,color: Colors.white,)
                    : Icon(CupertinoIcons.eye_slash,color:Colors.white),
              )
            : null,
        fillColor: Colors.transparent,
        filled: true,
      ),
    );
  }
}
