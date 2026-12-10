import 'package:flutter/material.dart';
import 'package:foody2/core/constants/app_colors.dart';
import 'package:foody2/core/constants/app_logo.dart';
import 'package:foody2/features/auth/view/signup_view.dart';
import 'package:foody2/features/auth/widgets/custom_btn.dart';
import 'package:foody2/root.dart';
import 'package:foody2/shared/custom_formfiled.dart';
import 'package:foody2/shared/custom_text.dart';
import 'package:gap/gap.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  //TextEditingController _email = TextEditingController();
  //TextEditingController _password = TextEditingController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: true,
        body: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Form(
                    key: _formkey,
                    child: Column(
                      children: [
                        Gap(180),
                        AppLogo(color: AppColors.primryColor, size: 80),
                        CustomText(
                          text: 'Welcome to our best Food App',
                          color: AppColors.primryColor,
                        ),
                        Gap(70),
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: AppColors.primryColor,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(25),
                                topRight: Radius.circular(25),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                              ),
                              child: Column(
                                children: [
                                  Gap(30),
                                  CustomFormfiled(
                                    hint: 'Email',
                                    isPssword: false,
                                    // controller: _email,
                                  ),
                                  Gap(10),
                                  GestureDetector(
                                    child: CustomFormfiled(
                                      hint: 'Password',
                                      isPssword: true,
                                      // controller: _password,
                                    ),
                                  ),
                                  Gap(15),
                                  CustomBtn(
                                    text: 'Login',
                                    color: AppColors.primryColor,
                                  ),
                                  Gap(10),
                                  CustomBtn(
                                    text: 'Create Account ?',
                                    color: Colors.white,
                                    textColor: AppColors.primryColor,
                                    ontap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (c) => SignupView(),
                                        ),
                                      );
                                    },
                                  ),
                                  Gap(2),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (c) => Root(),
                                        ),
                                      );
                                    },
                                    child: CustomText(
                                      text: 'Continue as a guest? ',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
