import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../core/constants/app_colors.dart';
import '../../../shared/custom_button.dart';
import '../../../shared/custom_text.dart';
import '../../../shared/shadow_widget.dart';

class CartItem extends StatefulWidget {
  const CartItem({
    super.key,
    required this.image,
    required this.title,
    required this.description,
  });

  final String image;
  final String title;
  final String description;

  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {
  int i = 1;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
      child: Card(
        color: Colors.white,
        elevation: 3,
        clipBehavior: Clip.none,
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 10.0, left: 20, top: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    alignment: Alignment.bottomCenter,
                    clipBehavior: Clip.none,
                    children: [
                      const Positioned(
                        bottom: -5,
                        child: BurgerFloorShadow(width: 180, height: 45),
                      ),
                      Image.asset(
                        widget.image,
                        width: 100,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),
                  CustomText(
                    text: widget.title,
                    weight: FontWeight.bold,
                    color: Colors.black,
                    size: 16,
                  ),
                  CustomText(
                    text: widget.description,
                    color: Colors.black54,
                    size: 14,
                  ),
                ],
              ),
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.only(
                bottom: 10.0,
                right: 20,
                top: 10.0,
              ),
              child: Column(
                children: [
                  Gap(28),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            i--;
                            if (i < 1) {
                              i = 1;
                            }
                          });
                        },
                        child: Container(
                          height: 37,
                          width: 37,
                          decoration: BoxDecoration(
                            color: AppColors.primryColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.remove, color: Colors.white),
                        ),
                      ),
                      Gap(20),
                      CustomText(text: '$i', color: Colors.black, size: 20),
                      Gap(20),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            i++;
                          });
                        },
                        child: Container(
                          height: 37,
                          width: 37,
                          decoration: BoxDecoration(
                            color: AppColors.primryColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.add, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  Gap(35),
                  CustomButton(text: 'Remove', height: 40, width: 140),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
