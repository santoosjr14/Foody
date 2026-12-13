import 'package:flutter/material.dart';
import 'package:foody2/core/constants/app_colors.dart';
import 'package:foody2/features/auth/view/login_view.dart';
import 'package:foody2/features/auth/widgets/custom_profile_txtfield.dart';
import 'package:gap/gap.dart';

import '../../../shared/custom_text.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _address = TextEditingController();

  @override
  void initState() {
    super.initState();

    _name.text = 'Santos';
    _email.text = 'Santos@gmail.com';
    _address.text = 'Alexandria 2 street aya kalmm ';
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _address.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: AppColors.primryColor,

        appBar: AppBar(
          backgroundColor: AppColors.primryColor,
          iconTheme: const IconThemeData(color: Colors.white),
          actions: const [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Icon(Icons.settings, color: Colors.white),
            ),
          ],
        ),

        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                const Gap(10),

                Center(
                  child: Container(
                    height: 120,
                    width: 120,
                    decoration: BoxDecoration(
                      image: const DecorationImage(
                        image: AssetImage(
                          'assets/imgs/test_images/profilepic.jpg',
                        ),
                        fit: BoxFit.cover,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.grey,
                      border: Border.all(width: 3, color: Colors.white),
                    ),
                  ),
                ),

                const Gap(20),

                CustomProfileTxtfield(controller: _name, labelText: 'Name'),

                const Gap(25),

                CustomProfileTxtfield(controller: _email, labelText: 'Email'),

                const Gap(25),

                CustomProfileTxtfield(
                  controller: _address,
                  labelText: 'Address',
                ),

                const Gap(30),

                const Divider(
                  color: Colors.white,
                  endIndent: 25,
                  indent: 25,
                  thickness: 1.09,
                ),

                const Gap(20),

                // Visa
                Container(
                  height: 80,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color(0xffF3F4F6),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/imgs/cash.png',
                          width: 65,
                          color: Colors.blue.shade800,
                        ),

                        const Gap(15),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomText(
                              text: 'Debit card',
                              size: 14,
                              color: Colors.black87,
                            ),

                            const Gap(5),

                            CustomText(
                              text: '3566 **** **** 0505',
                              size: 14,
                              color: Colors.grey.shade600,
                            ),
                          ],
                        ),

                        const Spacer(),

                        CustomText(text: 'Default', color: Colors.black54),
                      ],
                    ),
                  ),
                ),

                const Gap(20),
              ],
            ),
          ),
        ),

        bottomSheet: Container(
          height: 115,
          decoration: BoxDecoration(color: AppColors.primryColor),
          child: Row(
            children: [
              // Edit Profile
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 25,
                  ),
                  child: Container(
                    height: 65,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomText(
                          text: 'Edit Profile',
                          color: AppColors.primryColor,
                          size: 18,
                        ),

                        const Gap(15),

                        Image.asset(
                          'assets/imgs/icons/edit.png',
                          width: 25,
                          color: AppColors.primryColor,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Logout
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 3,
                    vertical: 25,
                  ),
                  child: Container(
                    height: 65,
                    decoration: BoxDecoration(
                      color: AppColors.primryColor,
                      border: Border.all(color: Colors.white, width: 3),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginView(),
                              ),
                            );
                          },
                          child: CustomText(
                            text: 'Log out',
                            color: Colors.white,
                            size: 18,
                          ),
                        ),

                        const Gap(15),

                        Image.asset(
                          'assets/imgs/icons/sign-out.png',
                          width: 25,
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
    );
  }
}
