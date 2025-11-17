import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/core/constants/api_colors.dart';
import 'package:hungry1/core/network/api_error.dart';
import 'package:hungry1/features/auth/data/auth_repo.dart';
import 'package:hungry1/features/auth/views/signup_view.dart';
import 'package:hungry1/features/auth/widgets/custom_btn.dart';
import 'package:hungry1/root.dart';
import 'package:hungry1/shared/custom_text.dart';
import 'package:hungry1/shared/custom_text_form.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  @override
  Widget build(BuildContext context) {
    TextEditingController _emailController = TextEditingController();
    TextEditingController _passwordController = TextEditingController();
    final GlobalKey<FormState> _form = GlobalKey();
    AuthRepo authRepo = AuthRepo();
    Future<void> login() async {
      try {
        final user = await authRepo.login(
            _emailController.text.trim(), _passwordController.text.trim());
        if (user != null) {
          Navigator.push(context, MaterialPageRoute(builder: (c) => Root()));
        }
      } catch (e) {
        String errorMsg = 'unhandled error in login';

        if (e is ApiError) {
          errorMsg = e.message;
        }
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(errorMsg)));
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(), //unfocus
        child: Center(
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
                    text: "Wlcome Back, Discover The Fast Food",
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
                    size: 13),
                Gap(70),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Gap(40),
                        CustomTextForm(
                          text: "Email Addres",
                          isPassword: false,
                          controller: _emailController,

                        ),
                        Gap(15),
                        CustomTextForm(
                          text: "Password ",
                          isPassword: true,
                          controller: _passwordController,
                        ),
                        Gap(35),
                        CustomAuthBtn(
                          text: "Login",
                          onTap: login,
                          color: Colors.transparent,
                          textColor: Colors.white,
                        ),
                        Gap(20),
                        CustomAuthBtn(
                          onTap: () => Navigator.push(context,
                              MaterialPageRoute(builder: (c) => SignupView())),
                          text: "Create Account",
                        ),
                        Gap(10),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (ctx) => Root()));
                          },
                          child: CustomText(
                            text: "Continue as a guest ?",
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            size: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
