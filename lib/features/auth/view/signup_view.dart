import 'package:flutter/material.dart';
import 'package:foody2/core/constants/app_colors.dart';
import 'package:foody2/core/constants/app_logo.dart';
import 'package:foody2/features/auth/view/login_view.dart';
import 'package:foody2/features/auth/widgets/custom_btn.dart';
import 'package:foody2/shared/custom_formfiled.dart';
import 'package:foody2/shared/custom_text.dart';
import 'package:gap/gap.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _pass = TextEditingController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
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
                      crossAxisAlignment: CrossAxisAlignment.center,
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
                                horizontal: 10,
                              ),
                              child: Column(
                                children: [
                                  Gap(30),

                                  // Name
                                  CustomFormfiled(
                                    controller: _name,
                                    hint: 'Name',
                                    isPssword: false,
                                    validator: (value) {
                                      if (value!.trim().length < 3) {
                                        return 'Name must be at least 3 characters';
                                      }

                                      if (value.trim().length > 30) {
                                        return 'Name cannot exceed 30 characters';
                                      }

                                      if (RegExp(r'\d').hasMatch(value)) {
                                        return 'Name cannot contain numbers';
                                      }

                                      return null;
                                    },
                                  ),

                                  Gap(10),

                                  // Email
                                  CustomFormfiled(
                                    hint: 'Email Address',
                                    validator: (value) {
                                      if (!RegExp(
                                        r'^[\w.-]+@[\w.-]+\.[a-zA-Z]{2,}$',
                                      ).hasMatch(value!)) {
                                        return 'Please enter a valid email';
                                      }

                                      return null;
                                    },
                                    isPssword: false,
                                    controller: _email,
                                  ),

                                  Gap(10),

                                  // Password
                                  CustomFormfiled(
                                    controller: _pass,
                                    validator: (value) {
                                      if (value!.length < 8) {
                                        return 'Password must be at least 8 characters';
                                      }

                                      if (!RegExp(r'^(?=.*[a-zA-Z])(?=.*\d).+$')
                                          .hasMatch(value)) {
                                        return 'Password must contain letters and numbers';
                                      }

                                      return null;
                                    },
                                    hint: 'Password',
                                    isPssword: true,
                                  ),

                                  Gap(10),

                                  // Confirm Password
                                  CustomFormfiled(
                                    hint: 'Confirm password',
                                    isPssword: true,
                                    validator: (value) {
                                      if (value != _pass.text) {
                                        return 'Passwords do not match';
                                      }

                                      return null;
                                    },
                                  ),

                                  Gap(15),

                                  // SignUp
                                  GestureDetector(
                                    onTap: () {
                                      if (_formkey.currentState!.validate()) {
                                        FocusScope.of(context).unfocus();
                                      }
                                    },
                                    child: CustomBtn(
                                      text: 'Sign up',
                                      color: AppColors.primryColor,
                                    ),
                                  ),

                                  Gap(10),

                                  CustomBtn(
                                    text: 'Go to Login?',
                                    color: Colors.white,
                                    textColor: AppColors.primryColor,
                                    ontap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (c) => LoginView(),
                                        ),
                                      );
                                    },
                                  ),

                                  Gap(20),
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
