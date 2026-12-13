import 'package:flutter/material.dart';
import 'package:foody2/core/constants/app_colors.dart';
import 'package:foody2/core/constants/app_logo.dart';
import 'package:foody2/core/network/api_error.dart';
import 'package:foody2/features/auth/data/auth_repo.dart';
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
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  final AuthRepo authRepo = AuthRepo();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> login() async {
    try {
      await authRepo.login(_email.text.trim(), _password.text);

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Root()),
      );
    } catch (e) {
      if (!mounted) return;

      String errorMsg = "Something went wrong";

      if (e is ApiError) {
        errorMsg = e.message;
      }

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(errorMsg)));
    }
  }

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

                                  // Email
                                  CustomFormfiled(
                                    hint: 'Email',
                                    isPssword: false,
                                    controller: _email,
                                    validator: (value) {
                                      if (value == null ||
                                          !RegExp(
                                            r'^[\w.-]+@[\w.-]+\.[a-zA-Z]{2,}$',
                                          ).hasMatch(value)) {
                                        return 'Please enter a valid email';
                                      }
                                      return null;
                                    },
                                  ),

                                  Gap(10),

                                  // Password
                                  CustomFormfiled(
                                    hint: 'Password',
                                    isPssword: true,
                                    controller: _password,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please enter your password';
                                      }
                                      return null;
                                    },
                                  ),

                                  Gap(15),

                                  // Login Button
                                  CustomBtn(
                                    ontap: () {
                                      if (_formkey.currentState?.validate() ??
                                          false) {
                                        FocusScope.of(context).unfocus();
                                        login();
                                      }
                                    },
                                    text: 'Login',
                                    color: AppColors.primryColor,
                                  ),

                                  Gap(10),

                                  // Create Account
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

                                  // Continue as Guest
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pushReplacement(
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
