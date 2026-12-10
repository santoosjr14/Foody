import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../shared/custom_button.dart';
import '../../../shared/custom_text.dart';
import '../../../shared/shadow_widget.dart';

class OrderItem extends StatelessWidget {
  const OrderItem({
    super.key,
    required this.title,
    required this.qty,
    required this.price,
    required this.image,
  });

  final String image;
  final String title;
  final String qty;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Card(
        color: Colors.white,
        elevation: 3,
        clipBehavior: Clip.none,
        child: Padding(
          padding: const EdgeInsets.only(
            right: 36.0,
            left: 35,
            top: 20,
            bottom: 20,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Stack(
                    alignment: Alignment.bottomCenter,
                    clipBehavior: Clip.none,
                    children: [
                      const Positioned(
                        bottom: -10,
                        child: BurgerFloorShadow(width: 200, height: 45),
                      ),
                      Image.asset(image, width: 100, fit: BoxFit.contain),
                    ],
                  ),
                  Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(text: title, color: Colors.black),
                      CustomText(
                        text: 'Qty : $qty',
                        color: Colors.black,
                        weight: FontWeight.normal,
                      ),
                      CustomText(
                        text: 'Price : \$$price',
                        color: Colors.black,
                        weight: FontWeight.normal,
                      ),
                    ],
                  ),
                ],
              ),
              Gap(20),
              CustomButton(
                text: 'Order Again',
                width: double.infinity,
                height: 50,
                color: Colors.grey.shade500,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
