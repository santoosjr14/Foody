import 'package:flutter/material.dart';
import 'package:foody2/core/constants/app_colors.dart';
import 'package:foody2/core/constants/app_logo.dart';
import 'package:foody2/features/auth/view/login_view.dart';
import 'package:foody2/features/auth/widgets/custom_btn.dart';
import 'package:foody2/shared/custom_formfiled.dart';
import 'package:foody2/shared/custom_text.dart';
import 'package:gap/gap.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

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
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              children: [
                                Gap(30),
                                CustomFormfiled(hint: 'Name', isPssword: false),
                                Gap(10),
                                CustomFormfiled(
                                  hint: 'Email Addres',
                                  isPssword: false,
                                ),
                                Gap(10),
                                CustomFormfiled(
                                  hint: 'Password',
                                  isPssword: true,
                                ),
                                Gap(10),
                                CustomFormfiled(
                                  hint: 'Confirm password',
                                  isPssword: true,
                                ),
                                Gap(15),
                                CustomBtn(
                                  text: 'Sign up',
                                  color: AppColors.primryColor,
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
            );
          },
        ),
      ),
    );
  }
}
