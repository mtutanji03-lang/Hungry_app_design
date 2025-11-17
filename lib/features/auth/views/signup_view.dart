import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/core/constants/api_colors.dart';
import 'package:hungry1/features/auth/views/login_view.dart';
import 'package:hungry1/features/auth/widgets/custom_btn.dart';
import 'package:hungry1/shared/custom_text.dart';
import 'package:hungry1/shared/custom_text_form.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextEditingController nameController = TextEditingController();
    TextEditingController passController = TextEditingController();
    TextEditingController confirmPassController = TextEditingController();
    final GlobalKey<FormState> _form = GlobalKey();
    return Scaffold(
      body: Center(
        child: Form(
          key: _form,
          child: Column(
            children: [
              Gap(100),
              SvgPicture.asset(
                "assets/logo/logo.svg",
                color: AppColors.primary,
              ),
              CustomText(
                text: "Welcome to our Food App",
                color: AppColors.primary,
              ),
              Gap(70),
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(20),
                        topLeft: Radius.circular(20)),
                  ),
                  child: Column(
                    children: [
                      Gap(40),
                      CustomTextForm(
                        text: "Name",
                        isPassword: false,
                        controller: nameController,
                      ),
                      Gap(15),
                      CustomTextForm(
                        text: "Name",
                        isPassword: false,
                        controller: nameController,
                      ),
                      Gap(15),
                      CustomTextForm(
                        text: "Email Address",
                        isPassword: false,
                        controller: emailController,
                      ),
                      Gap(15),
                      CustomTextForm(
                        text: "Password",
                        isPassword: true,
                        controller: passController,
                      ),
                      Gap(35),

                      CustomAuthBtn(
                        onTap: () {
                          if (_form.currentState!.validate()) {}
                        },
                        text: "Sign Up",
                      ),
                      Gap(25),
                      CustomAuthBtn(
                        onTap: () => Navigator.push(context,
                            MaterialPageRoute(builder: (c) => LoginView())),
                        text: "Go To Login",
                        color:Colors.transparent ,
                        textColor: Colors.white,
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
