import 'package:flutter/material.dart';
import 'package:foody2/core/constants/app_colors.dart';
import 'package:foody2/core/constants/app_logo.dart';
import 'package:foody2/shared/custom_text.dart';

class UsernameHeader extends StatelessWidget {
  const UsernameHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppLogo(color: AppColors.primryColor, size: 52),
              CustomText(
                text: 'Hello, Mahmoud Gamal',
                color: Colors.grey.shade700,
                size: 13,
              ),
            ],
          ),
          Spacer(),

          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/imgs/test_images/profilepic.jpg'),
              ),
              borderRadius: BorderRadius.circular(20),
              color: Colors.grey,
              border: Border.all(width: 3, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
